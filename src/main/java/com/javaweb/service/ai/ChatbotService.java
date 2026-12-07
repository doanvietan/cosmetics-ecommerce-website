package com.javaweb.service.ai;
import org.springframework.stereotype.Service;


import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;

import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.javaweb.dao.IAIChatHistoryDAO;
import com.javaweb.dao.IProductAttributeDAO;
import com.javaweb.dao.IProductDAO;
import com.javaweb.dao.ISkinProfileDAO;
import com.javaweb.dto.ChatResponseDTO;
import com.javaweb.model.AIChatMessageModel;
import com.javaweb.model.ProductAttributeModel;
import com.javaweb.model.ProductModel;
import com.javaweb.model.SkinProfileModel;
import com.javaweb.util.JsonUtil;

/**
 * Dịch vụ xử lý hội thoại thông minh giữa người dùng và Trợ lý AI TheFace
 */
@Service
public class ChatbotService {

    @Autowired
    private GeminiApiService geminiApiService;

    @Autowired
    private ISkinProfileDAO skinProfileDAO;

    @Autowired
    private IProductDAO productDAO;

    @Autowired
    private IProductAttributeDAO productAttributeDAO;

    @Autowired
    private IAIChatHistoryDAO aiChatHistoryDAO;

    private final PromptBuilder promptBuilder = new PromptBuilder();

    /**
     * Xử lý một tin nhắn từ khách hàng và trả về phản hồi từ AI
     *
     * @param userId      ID người dùng (nếu chưa đăng nhập có thể là 0)
     * @param sessionId   Mã phiên làm việc hội thoại
     * @param userMessage Nội dung câu hỏi/yêu cầu của khách hàng
     * @return ChatResponseDTO chứa câu trả lời, sản phẩm gợi ý và câu hỏi tiếp theo
     */
    public ChatResponseDTO processMessage(int userId, String sessionId, String userMessage) {
        if (userMessage == null || userMessage.trim().isEmpty()) {
            return new ChatResponseDTO("Bạn vui lòng nhập nội dung cần tư vấn nhé!", new ArrayList<>(), null, new ArrayList<>());
        }

        // 1. Tải hồ sơ da nếu người dùng đã đăng nhập
        SkinProfileModel skinProfile = null;
        if (userId > 0) {
            skinProfile = skinProfileDAO.findByUserId(userId);
        }

        // 2. Tải danh mục sản phẩm và thuộc tính
        List<ProductModel> products = productDAO.productFindAll();
        List<ProductAttributeModel> attributes = productAttributeDAO.findAll();

        // 3. Tải lịch sử hội thoại gần đây trong phiên
        List<AIChatMessageModel> historyList = null;
        if (sessionId != null && !sessionId.trim().isEmpty()) {
            historyList = aiChatHistoryDAO.findBySessionId(sessionId);
        }

        // 4. Xây dựng System Prompt với PromptBuilder
        String systemPrompt = promptBuilder.buildChatbotSystemPrompt(skinProfile, products, attributes);

        // 5. Chuyển đổi lịch sử chat thành định dạng List<Map<String, String>>
        List<Map<String, String>> chatHistory = new ArrayList<>();
        if (historyList != null && !historyList.isEmpty()) {
            // Giới hạn lấy tối đa 10 tin nhắn gần nhất để tối ưu token
            int startIdx = Math.max(0, historyList.size() - 10);
            for (int i = startIdx; i < historyList.size(); i++) {
                AIChatMessageModel msg = historyList.get(i);
                Map<String, String> item = new HashMap<>();
                item.put("role", msg.getMessageRole());
                item.put("content", msg.getMessageContent());
                chatHistory.add(item);
            }
        }

        // 6. Gọi Gemini API để sinh nội dung tư vấn
        String rawResponse = geminiApiService.generateContent(systemPrompt, userMessage, chatHistory);

        // 7. Phân tích kết quả JSON từ phản hồi của AI
        String message = rawResponse;
        List<Integer> recommendedProductIds = new ArrayList<>();
        String followUpQuestion = null;

        try {
            String jsonStr = extractJsonString(rawResponse);
            if (jsonStr != null) {
                JsonObject obj = JsonParser.parseString(jsonStr).getAsJsonObject();
                if (obj.has("message") && !obj.get("message").isJsonNull()) {
                    message = obj.get("message").getAsString();
                }
                if (obj.has("recommended_product_ids") && obj.get("recommended_product_ids").isJsonArray()) {
                    JsonArray arr = obj.getAsJsonArray("recommended_product_ids");
                    for (JsonElement el : arr) {
                        try {
                            recommendedProductIds.add(el.getAsInt());
                        } catch (Exception ignored) {}
                    }
                }
                if (obj.has("follow_up_question") && !obj.get("follow_up_question").isJsonNull()) {
                    followUpQuestion = obj.get("follow_up_question").getAsString();
                }
            }
        } catch (Exception e) {
            System.err.println("[ChatbotService] Không thể phân tích JSON từ AI, dùng văn bản gốc: " + e.getMessage());
            message = rawResponse;
        }

        // 8. Lưu tin nhắn của người dùng và phản hồi của trợ lý vào cơ sở dữ liệu
        // Không lưu nếu phản hồi là thông báo lỗi fallback để tránh làm bẩn lịch sử hội thoại
        boolean isFallbackError = message != null && message.startsWith(GeminiApiService.FALLBACK_ERROR_PREFIX);
        if (!isFallbackError && userId > 0 && sessionId != null && !sessionId.trim().isEmpty()) {
            try {
                // Lưu tin nhắn user
                AIChatMessageModel userMsgModel = new AIChatMessageModel(
                    userId, sessionId, "user", userMessage.trim(), null
                );
                aiChatHistoryDAO.insert(userMsgModel);

                // Lưu phản hồi của trợ lý
                String recIdsJson = !recommendedProductIds.isEmpty() ? JsonUtil.toJson(recommendedProductIds) : null;
                AIChatMessageModel botMsgModel = new AIChatMessageModel(
                    userId, sessionId, "assistant", message, recIdsJson
                );
                aiChatHistoryDAO.insert(botMsgModel);
            } catch (Exception e) {
                System.err.println("[ChatbotService] Lỗi khi lưu lịch sử chat: " + e.getMessage());
            }
        }

        // 9. Tải chi tiết ProductModel cho các mã sản phẩm được gợi ý
        List<ProductModel> recommendedProducts = new ArrayList<>();
        if (!recommendedProductIds.isEmpty()) {
            for (Integer prodId : recommendedProductIds) {
                if (prodId == null) continue;
                ProductModel prod = productDAO.productFindById(prodId);
                if (prod != null) {
                    recommendedProducts.add(prod);
                }
            }
        }

        return new ChatResponseDTO(message, recommendedProductIds, followUpQuestion, recommendedProducts);
    }

    /**
     * Trích xuất chuỗi JSON thuần túy nằm giữa '{' và '}' từ phản hồi thô của LLM
     */
    private String extractJsonString(String raw) {
        if (raw == null) return null;
        String trimmed = raw.trim();

        // Xóa markdown code block nếu có
        if (trimmed.startsWith("```json")) {
            trimmed = trimmed.substring(7);
        } else if (trimmed.startsWith("```")) {
            trimmed = trimmed.substring(3);
        }
        if (trimmed.endsWith("```")) {
            trimmed = trimmed.substring(0, trimmed.length() - 3);
        }
        trimmed = trimmed.trim();

        int firstBrace = trimmed.indexOf('{');
        int lastBrace = trimmed.lastIndexOf('}');
        if (firstBrace >= 0 && lastBrace > firstBrace) {
            return trimmed.substring(firstBrace, lastBrace + 1);
        }
        return null;
    }

    /**
     * Lấy toàn bộ lịch sử trò chuyện theo sessionId
     */
     public List<AIChatMessageModel> getChatHistory(String sessionId) {
         if (sessionId == null || sessionId.trim().isEmpty()) {
             return new ArrayList<>();
         }
         return aiChatHistoryDAO.findBySessionId(sessionId);
     }

    /**
     * Lấy lịch sử trò chuyện gần nhất theo userId
     */
     public List<AIChatMessageModel> getRecentChatHistory(int userId, int limit) {
         if (userId <= 0) {
             return new ArrayList<>();
         }
         return aiChatHistoryDAO.findRecentByUserId(userId, limit);
     }

    /**
     * Lấy thông tin sản phẩm theo productId
     */
     public ProductModel getProductById(int productId) {
         return productDAO.productFindById(productId);
     }
}
