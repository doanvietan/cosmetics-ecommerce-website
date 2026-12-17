package com.javaweb.service.ai;

import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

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
import com.javaweb.dto.RagContext;
import com.javaweb.model.AIChatMessageModel;
import com.javaweb.model.ProductAttributeModel;
import com.javaweb.model.ProductModel;
import com.javaweb.model.SkinProfileModel;
import com.javaweb.util.ConfigUtil;
import com.javaweb.util.JsonUtil;

/**
 * Dịch vụ xử lý hội thoại thông minh giữa người dùng và Trợ lý AI TheFace (tích hợp Hybrid RAG)
 */
@Service
public class ChatbotService {

    @Autowired
    private GeminiApiService geminiApiService;

    @Autowired
    private RagRetrievalService ragRetrievalService;

    @Autowired
    private PromptBuilder promptBuilder;

    @Autowired
    private ISkinProfileDAO skinProfileDAO;

    @Autowired
    private IProductDAO productDAO;

    @Autowired
    private IProductAttributeDAO productAttributeDAO;

    @Autowired
    private IAIChatHistoryDAO aiChatHistoryDAO;

    /**
     * Xử lý một tin nhắn từ khách hàng qua pipeline Hybrid RAG -> Gemini LLM -> Hậu kiểm an toàn dị ứng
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

        // 2. Tải tối đa 10 tin nhắn gần đây trong phiên làm ngữ cảnh hội thoại
        List<AIChatMessageModel> historyList = null;
        if (sessionId != null && !sessionId.trim().isEmpty()) {
            historyList = aiChatHistoryDAO.findBySessionId(sessionId);
        }
        List<Map<String, String>> chatHistory = new ArrayList<>();
        if (historyList != null && !historyList.isEmpty()) {
            int startIdx = Math.max(0, historyList.size() - 10);
            for (int i = startIdx; i < historyList.size(); i++) {
                AIChatMessageModel msg = historyList.get(i);
                Map<String, String> item = new HashMap<>();
                item.put("role", msg.getMessageRole());
                item.put("content", msg.getMessageContent());
                chatHistory.add(item);
            }
        }

        // 3. Truy xuất ngữ cảnh Hybrid RAG (hoặc fallback full danh mục nếu tắt rag.enabled)
        String systemPrompt;
        boolean ragEnabled = ConfigUtil.getBoolean("rag.enabled", true);
        if (ragEnabled) {
            RagContext ragContext = ragRetrievalService.retrieve(userMessage, skinProfile, chatHistory);
            systemPrompt = promptBuilder.buildRagSystemPrompt(skinProfile, ragContext);
        } else {
            List<ProductModel> products = productDAO.productFindAll();
            List<ProductAttributeModel> attributes = productAttributeDAO.findAll();
            systemPrompt = promptBuilder.buildChatbotSystemPrompt(skinProfile, products, attributes);
        }

        // 4. Gọi Gemini API để sinh nội dung tư vấn dựa trên ngữ cảnh RAG
        String rawResponse = geminiApiService.generateContent(systemPrompt, userMessage, chatHistory);

        // 5. Phân tích JSON phản hồi từ AI
        String message = rawResponse;
        Set<Integer> rawIds = new LinkedHashSet<>();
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
                            rawIds.add(el.getAsInt());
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

        // 6. Hậu kiểm an toàn dị ứng & tồn kho cho các sản phẩm được AI đề xuất
        List<Integer> verifiedProductIds = new ArrayList<>();
        List<ProductModel> recommendedProducts = new ArrayList<>();
        for (Integer prodId : rawIds) {
            if (prodId == null) continue;
            ProductModel prod = productDAO.productFindById(prodId);
            if (prod == null || !prod.isActive() || prod.getProductQuantity() <= 0) {
                continue;
            }
            ProductAttributeModel attr = productAttributeDAO.findByProductId(prodId);
            if (!ragRetrievalService.isProductSafeForUser(attr, skinProfile, userMessage)) {
                continue;
            }
            verifiedProductIds.add(prodId);
            recommendedProducts.add(prod);
        }

        // 7. Lưu lịch sử hội thoại (bỏ qua phản hồi lỗi fallback)
        boolean isFallbackError = message != null && message.startsWith(GeminiApiService.FALLBACK_ERROR_PREFIX);
        if (!isFallbackError && userId > 0 && sessionId != null && !sessionId.trim().isEmpty()) {
            try {
                AIChatMessageModel userMsgModel = new AIChatMessageModel(
                    userId, sessionId, "user", userMessage.trim(), null
                );
                aiChatHistoryDAO.insert(userMsgModel);

                String recIdsJson = !verifiedProductIds.isEmpty() ? JsonUtil.toJson(verifiedProductIds) : null;
                AIChatMessageModel botMsgModel = new AIChatMessageModel(
                    userId, sessionId, "assistant", message, recIdsJson
                );
                aiChatHistoryDAO.insert(botMsgModel);
            } catch (Exception e) {
                System.err.println("[ChatbotService] Lỗi khi lưu lịch sử chat: " + e.getMessage());
            }
        }

        return new ChatResponseDTO(message, verifiedProductIds, followUpQuestion, recommendedProducts);
    }

    private String extractJsonString(String raw) {
        if (raw == null) return null;
        String trimmed = raw.trim();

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

    public List<AIChatMessageModel> getChatHistory(String sessionId) {
        if (sessionId == null || sessionId.trim().isEmpty()) {
            return new ArrayList<>();
        }
        return aiChatHistoryDAO.findBySessionId(sessionId);
    }

    public List<AIChatMessageModel> getRecentChatHistory(int userId, int limit) {
        if (userId <= 0) {
            return new ArrayList<>();
        }
        return aiChatHistoryDAO.findRecentByUserId(userId, limit);
    }

    public ProductModel getProductById(int productId) {
        return productDAO.productFindById(productId);
    }
}
