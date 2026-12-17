package com.javaweb.service.ai;

import org.springframework.stereotype.Service;

import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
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
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.javaweb.util.ConfigUtil;

/**
 * Service gọi trực tiếp Gemini REST API (Sinh hội thoại & Vector Embeddings cho RAG)
 */
@Service
public class GeminiApiService {

    public static final String FALLBACK_ERROR_PREFIX = "Xin lỗi, hệ thống tư vấn AI đang bận hoặc gặp sự cố kết nối";

    private static final String DEFAULT_FALLBACK_RESPONSE =
        "{\"message\": \"Xin lỗi, hệ thống tư vấn AI đang bận hoặc gặp sự cố kết nối. Vui lòng thử lại sau ít phút.\", \"recommended_product_ids\": [], \"follow_up_question\": \"Bạn có muốn tìm hiểu sản phẩm nào khác không?\"}";

    private static final int EMBED_BATCH_LIMIT = 80;

    private String resolveApiKey() {
        String apiKey = System.getenv("GEMINI_API_KEY");
        if (apiKey == null || apiKey.trim().isEmpty()) {
            apiKey = ConfigUtil.get("gemini.api.key", "");
        }
        if (apiKey == null || apiKey.trim().isEmpty() || "YOUR_GEMINI_API_KEY_HERE".equals(apiKey.trim())) {
            return null;
        }
        return apiKey.trim();
    }

    /**
     * Sinh vector nhúng L2-normalized cho một câu truy vấn đơn lẻ (dùng khi người dùng chat)
     */
    public float[] embedText(String text) {
        if (text == null || text.trim().isEmpty()) {
            return new float[0];
        }
        String apiKey = resolveApiKey();
        if (apiKey == null) {
            return new float[0];
        }

        String baseUrl = ConfigUtil.get("gemini.api.url", "https://generativelanguage.googleapis.com/v1beta/models");
        String embedModel = ConfigUtil.get("gemini.embedding.model", "gemini-embedding-001").trim();
        int dimension = ConfigUtil.getInt("gemini.embedding.dimension", 768);
        String endpointUrl = baseUrl + "/" + embedModel + ":embedContent?key=" + apiKey;

        JsonObject body = buildEmbedItem(embedModel, text.trim(), dimension);
        RequestConfig requestConfig = RequestConfig.custom()
                .setConnectionRequestTimeout(Timeout.ofSeconds(8))
                .setResponseTimeout(Timeout.ofSeconds(15))
                .build();

        try (CloseableHttpClient httpClient = HttpClients.custom()
                .setDefaultRequestConfig(requestConfig)
                .build()) {
            HttpPost post = new HttpPost(endpointUrl);
            post.setHeader("Content-Type", "application/json; charset=UTF-8");
            post.setEntity(new StringEntity(body.toString(), ContentType.APPLICATION_JSON));

            String responseText = httpClient.execute(post, response -> {
                int code = response.getCode();
                String respBody = response.getEntity() != null
                        ? EntityUtils.toString(response.getEntity(), StandardCharsets.UTF_8) : "";
                if (code >= 200 && code < 300) {
                    return respBody;
                }
                System.err.println("[GeminiApiService] embedContent lỗi HTTP " + code + ": " + respBody);
                return null;
            });

            if (responseText != null && !responseText.isEmpty()) {
                JsonObject root = JsonParser.parseString(responseText).getAsJsonObject();
                if (root.has("embedding") && root.get("embedding").isJsonObject()) {
                    return parseAndNormalizeVector(root.getAsJsonObject("embedding"));
                }
            }
        } catch (Exception e) {
            System.err.println("[GeminiApiService] Ngoại lệ khi tạo embedding: " + e.getMessage());
        }
        return new float[0];
    }

    /**
     * Sinh vector nhúng theo lô (batchEmbedContents) cho danh sách tài liệu sản phẩm & tri thức da liễu
     */
    public List<float[]> embedBatch(List<String> texts) {
        if (texts == null || texts.isEmpty()) {
            return Collections.emptyList();
        }
        String apiKey = resolveApiKey();
        if (apiKey == null) {
            return Collections.emptyList();
        }

        String baseUrl = ConfigUtil.get("gemini.api.url", "https://generativelanguage.googleapis.com/v1beta/models");
        String embedModel = ConfigUtil.get("gemini.embedding.model", "gemini-embedding-001").trim();
        int dimension = ConfigUtil.getInt("gemini.embedding.dimension", 768);
        String endpointUrl = baseUrl + "/" + embedModel + ":batchEmbedContents?key=" + apiKey;

        RequestConfig requestConfig = RequestConfig.custom()
                .setConnectionRequestTimeout(Timeout.ofSeconds(10))
                .setResponseTimeout(Timeout.ofSeconds(30))
                .build();

        List<float[]> allVectors = new ArrayList<>(texts.size());
        try (CloseableHttpClient httpClient = HttpClients.custom()
                .setDefaultRequestConfig(requestConfig)
                .build()) {
            for (int start = 0; start < texts.size(); start += EMBED_BATCH_LIMIT) {
                int end = Math.min(start + EMBED_BATCH_LIMIT, texts.size());
                JsonArray requestsArr = new JsonArray();
                for (int i = start; i < end; i++) {
                    String t = texts.get(i) != null ? texts.get(i).trim() : "";
                    requestsArr.add(buildEmbedItem(embedModel, t.isEmpty() ? "empty" : t, dimension));
                }
                JsonObject batchBody = new JsonObject();
                batchBody.add("requests", requestsArr);

                HttpPost post = new HttpPost(endpointUrl);
                post.setHeader("Content-Type", "application/json; charset=UTF-8");
                post.setEntity(new StringEntity(batchBody.toString(), ContentType.APPLICATION_JSON));

                String responseText = httpClient.execute(post, response -> {
                    int code = response.getCode();
                    String respBody = response.getEntity() != null
                            ? EntityUtils.toString(response.getEntity(), StandardCharsets.UTF_8) : "";
                    if (code >= 200 && code < 300) {
                        return respBody;
                    }
                    System.err.println("[GeminiApiService] batchEmbedContents lỗi HTTP " + code + ": " + respBody);
                    return null;
                });

                if (responseText == null || responseText.isEmpty()) {
                    return Collections.emptyList();
                }

                JsonObject root = JsonParser.parseString(responseText).getAsJsonObject();
                if (!root.has("embeddings") || !root.get("embeddings").isJsonArray()) {
                    return Collections.emptyList();
                }
                JsonArray embs = root.getAsJsonArray("embeddings");
                if (embs.size() != (end - start)) {
                    return Collections.emptyList();
                }
                for (JsonElement el : embs) {
                    allVectors.add(parseAndNormalizeVector(el.getAsJsonObject()));
                }
            }
            return allVectors;
        } catch (Exception e) {
            System.err.println("[GeminiApiService] Ngoại lệ khi batch embedding: " + e.getMessage());
            return Collections.emptyList();
        }
    }

    private JsonObject buildEmbedItem(String embedModel, String text, int dimension) {
        JsonObject item = new JsonObject();
        item.addProperty("model", "models/" + embedModel);
        JsonObject content = new JsonObject();
        JsonArray parts = new JsonArray();
        JsonObject textPart = new JsonObject();
        textPart.addProperty("text", text);
        parts.add(textPart);
        content.add("parts", parts);
        item.add("content", content);
        if (dimension > 0) {
            item.addProperty("outputDimensionality", dimension);
        }
        return item;
    }

    private float[] parseAndNormalizeVector(JsonObject embeddingObj) {
        if (embeddingObj == null || !embeddingObj.has("values") || !embeddingObj.get("values").isJsonArray()) {
            return new float[0];
        }
        JsonArray values = embeddingObj.getAsJsonArray("values");
        float[] vec = new float[values.size()];
        double sumSq = 0.0;
        for (int i = 0; i < values.size(); i++) {
            float v = values.get(i).getAsFloat();
            vec[i] = v;
            sumSq += (double) v * v;
        }
        if (sumSq > 0.0) {
            float invNorm = (float) (1.0 / Math.sqrt(sumSq));
            for (int i = 0; i < vec.length; i++) {
                vec[i] *= invNorm;
            }
        }
        return vec;
    }

    /**
     * Gửi yêu cầu sinh nội dung tới Gemini REST API (có tự động fallback model dự phòng khi quá tải)
     */
    public String generateContent(String systemPrompt, String userMessage, List<Map<String, String>> chatHistory) {
        String apiKey = resolveApiKey();
        if (apiKey == null) {
            System.err.println("[GeminiApiService] Gemini API Key chưa được cấu hình hợp lệ trong config.properties.");
            return "{\"message\": \"Xin chào! Tôi là trợ lý AI TheFace Shop. Hiện tại hệ thống chưa được kích hoạt khóa Gemini API. Vui lòng liên hệ quản trị viên.\", \"recommended_product_ids\": [], \"follow_up_question\": \"Bạn cần hỗ trợ gì khác không?\"}";
        }

        String baseUrl = ConfigUtil.get("gemini.api.url", "https://generativelanguage.googleapis.com/v1beta/models");
        String primaryModel = ConfigUtil.get("gemini.model", "gemini-2.5-flash");
        String fallbackConfig = ConfigUtil.get("gemini.fallback.models", "gemini-2.5-flash-lite,gemini-flash-latest");
        int maxTokens = ConfigUtil.getInt("gemini.max.tokens", 2048);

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
                String endpointUrl = baseUrl + "/" + model + ":generateContent?key=" + apiKey;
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

        if (systemPrompt != null && !systemPrompt.trim().isEmpty()) {
            JsonObject sysInstruction = new JsonObject();
            JsonArray sysParts = new JsonArray();
            JsonObject sysTextPart = new JsonObject();
            sysTextPart.addProperty("text", systemPrompt.trim());
            sysParts.add(sysTextPart);
            sysInstruction.add("parts", sysParts);
            requestBody.add("system_instruction", sysInstruction);
        }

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
