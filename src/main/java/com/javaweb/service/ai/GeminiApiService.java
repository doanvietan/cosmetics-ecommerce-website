package com.javaweb.service.ai;
import org.springframework.stereotype.Service;


import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

import org.apache.hc.client5.http.classic.methods.HttpPost;
import org.apache.hc.client5.http.config.RequestConfig;
import org.apache.hc.client5.http.impl.classic.CloseableHttpClient;
import org.apache.hc.client5.http.impl.classic.HttpClients;
import org.apache.hc.core5.http.ContentType;
import org.apache.hc.core5.http.io.entity.EntityUtils;
import org.apache.hc.core5.http.io.entity.StringEntity;
import org.apache.hc.core5.util.Timeout;

import com.google.gson.JsonArray;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.javaweb.util.ConfigUtil;

/**
 * Service gọi trực tiếp Gemini REST API thông qua Apache HttpClient5
 */
@Service
public class GeminiApiService {

    public static final String FALLBACK_ERROR_PREFIX = "Xin lỗi, hệ thống tư vấn AI đang bận hoặc gặp sự cố kết nối";

    private static final String DEFAULT_FALLBACK_RESPONSE = 
        "{\"message\": \"Xin lỗi, hệ thống tư vấn AI đang bận hoặc gặp sự cố kết nối. Vui lòng thử lại sau ít phút.\", \"recommended_product_ids\": [], \"follow_up_question\": \"Bạn có muốn tìm hiểu sản phẩm nào khác không?\"}";

    /**
     * Gửi yêu cầu sinh nội dung tới Gemini REST API (có tự động fallback model dự phòng khi quá tải)
     *
     * @param systemPrompt Lời nhắc hệ thống (chỉ thị vai trò, quy tắc, dữ liệu sản phẩm)
     * @param userMessage  Tin nhắn người dùng hiện tại
     * @param chatHistory  Lịch sử hội thoại trước đó (danh sách Map role và content)
     * @return Chuỗi phản hồi từ Gemini API (thường là chuỗi JSON hoặc văn bản)
     */
    public String generateContent(String systemPrompt, String userMessage, List<Map<String, String>> chatHistory) {
        String apiKey = System.getenv("GEMINI_API_KEY");
        if (apiKey == null || apiKey.trim().isEmpty()) {
            apiKey = ConfigUtil.get("gemini.api.key", "");
        }
        if (apiKey == null || apiKey.trim().isEmpty() || "YOUR_GEMINI_API_KEY_HERE".equals(apiKey.trim())) {
            System.err.println("[GeminiApiService] Gemini API Key chưa được cấu hình hợp lệ trong config.properties.");
            return "{\"message\": \"Xin chào! Tôi là trợ lý AI TheFace Shop. Hiện tại hệ thống chưa được kích hoạt khóa Gemini API. Vui lòng liên hệ quản trị viên.\", \"recommended_product_ids\": [], \"follow_up_question\": \"Bạn cần hỗ trợ gì khác không?\"}";
        }

        String baseUrl = ConfigUtil.get("gemini.api.url", "https://generativelanguage.googleapis.com/v1beta/models");
        String primaryModel = ConfigUtil.get("gemini.model", "gemini-2.5-flash");
        String fallbackConfig = ConfigUtil.get("gemini.fallback.models", "gemini-2.5-flash-lite,gemini-flash-latest");
        int maxTokens = ConfigUtil.getInt("gemini.max.tokens", 2048);

        // Xây dựng danh sách model ưu tiên: model chính -> các model dự phòng
        Set<String> modelCandidates = new LinkedHashSet<>();
        if (primaryModel != null && !primaryModel.trim().isEmpty()) {
            modelCandidates.add(primaryModel.trim());
        }
        if (fallbackConfig != null && !fallbackConfig.trim().isEmpty()) {
            for (String m : fallbackConfig.split(",")) {
                if (m != null && !m.trim().isEmpty()) {
                    modelCandidates.add(m.trim());
                }
            }
        }
        modelCandidates.add("gemini-2.5-flash");

        JsonObject requestBody = buildRequestBody(systemPrompt, userMessage, chatHistory, maxTokens);

        RequestConfig requestConfig = RequestConfig.custom()
                .setConnectionRequestTimeout(Timeout.ofSeconds(10))
                .setResponseTimeout(Timeout.ofSeconds(25))
                .build();

        try (CloseableHttpClient httpClient = HttpClients.custom()
                .setDefaultRequestConfig(requestConfig)
                .build()) {
            for (String model : modelCandidates) {
                String endpointUrl = baseUrl + "/" + model + ":generateContent?key=" + apiKey.trim();
                String result = callSingleModel(httpClient, endpointUrl, model, requestBody);
                if (result != null && !result.trim().isEmpty()) {
                    return result;
                }
            }
        } catch (Exception e) {
            System.err.println("[GeminiApiService] Ngoại lệ khi khởi tạo HttpClient: " + e.getMessage());
            e.printStackTrace();
        }

        return DEFAULT_FALLBACK_RESPONSE;
    }

    private JsonObject buildRequestBody(String systemPrompt, String userMessage, List<Map<String, String>> chatHistory, int maxTokens) {
        JsonObject requestBody = new JsonObject();

        // 1. system_instruction
        if (systemPrompt != null && !systemPrompt.trim().isEmpty()) {
            JsonObject sysInstruction = new JsonObject();
            JsonArray sysParts = new JsonArray();
            JsonObject sysTextPart = new JsonObject();
            sysTextPart.addProperty("text", systemPrompt.trim());
            sysParts.add(sysTextPart);
            sysInstruction.add("parts", sysParts);
            requestBody.add("system_instruction", sysInstruction);
        }

        // 2. contents (lọc bỏ các câu fallback lỗi cũ để không làm nhiễu ngữ cảnh)
        JsonArray contents = new JsonArray();
        if (chatHistory != null) {
            for (Map<String, String> item : chatHistory) {
                if (item == null) continue;
                String role = item.get("role");
                String content = item.get("content");
                if (content == null) {
                    content = item.get("message");
                }
                if (content == null || content.trim().isEmpty()) continue;
                if (content.contains(FALLBACK_ERROR_PREFIX)) continue;

                String geminiRole = ("assistant".equalsIgnoreCase(role) || "model".equalsIgnoreCase(role)) ? "model" : "user";

                JsonObject turn = new JsonObject();
                turn.addProperty("role", geminiRole);
                JsonArray parts = new JsonArray();
                JsonObject textPart = new JsonObject();
                textPart.addProperty("text", content.trim());
                parts.add(textPart);
                turn.add("parts", parts);
                contents.add(turn);
            }
        }

        if (userMessage != null && !userMessage.trim().isEmpty()) {
            JsonObject currentTurn = new JsonObject();
            currentTurn.addProperty("role", "user");
            JsonArray parts = new JsonArray();
            JsonObject textPart = new JsonObject();
            textPart.addProperty("text", userMessage.trim());
            parts.add(textPart);
            currentTurn.add("parts", parts);
            contents.add(currentTurn);
        }

        requestBody.add("contents", contents);

        // 3. generationConfig (ép trả về JSON thuần túy)
        JsonObject genConfig = new JsonObject();
        genConfig.addProperty("temperature", 0.7);
        genConfig.addProperty("maxOutputTokens", maxTokens);
        genConfig.addProperty("responseMimeType", "application/json");
        requestBody.add("generationConfig", genConfig);

        return requestBody;
    }

    private String callSingleModel(CloseableHttpClient httpClient, String endpointUrl, String model, JsonObject requestBody) {
        try {
            HttpPost postRequest = new HttpPost(endpointUrl);
            postRequest.setHeader("Content-Type", "application/json; charset=UTF-8");
            postRequest.setEntity(new StringEntity(requestBody.toString(), ContentType.APPLICATION_JSON));

            String responseText = httpClient.execute(postRequest, response -> {
                int statusCode = response.getCode();
                String body = response.getEntity() != null
                        ? EntityUtils.toString(response.getEntity(), StandardCharsets.UTF_8)
                        : "";

                if (statusCode >= 200 && statusCode < 300) {
                    return body;
                } else {
                    System.err.println("[GeminiApiService] Model " + model + " lỗi HTTP " + statusCode + ": " + body);
                    return null;
                }
            });

            if (responseText != null && !responseText.trim().isEmpty()) {
                JsonObject jsonResponse = JsonParser.parseString(responseText).getAsJsonObject();
                if (jsonResponse.has("candidates")) {
                    JsonArray candidates = jsonResponse.getAsJsonArray("candidates");
                    if (candidates.size() > 0) {
                        JsonObject candidate = candidates.get(0).getAsJsonObject();
                        if (candidate.has("content")) {
                            JsonObject content = candidate.getAsJsonObject("content");
                            if (content.has("parts")) {
                                JsonArray parts = content.getAsJsonArray("parts");
                                if (parts.size() > 0) {
                                    JsonObject firstPart = parts.get(0).getAsJsonObject();
                                    if (firstPart.has("text")) {
                                        return firstPart.get("text").getAsString();
                                    }
                                }
                            }
                        }
                    }
                }
            }
        } catch (Exception e) {
            System.err.println("[GeminiApiService] Ngoại lệ khi gọi model " + model + ": " + e.getMessage());
        }
        return null;
    }
}
