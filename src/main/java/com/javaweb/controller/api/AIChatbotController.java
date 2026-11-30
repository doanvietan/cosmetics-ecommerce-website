package com.javaweb.controller.api;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonParser;
import com.javaweb.dto.ChatRequestDTO;
import com.javaweb.dto.ChatResponseDTO;
import com.javaweb.model.AIChatMessageModel;
import com.javaweb.model.ProductModel;
import com.javaweb.service.ai.ChatbotService;

import jakarta.servlet.http.HttpSession;

@RestController
@RequestMapping("/api/chatbot")
public class AIChatbotController {

    @Autowired
    private ChatbotService chatbotService;

    @GetMapping
    public ResponseEntity<?> getChatHistory(@RequestParam(value = "sessionId", required = false) String sessionId,
                                            HttpSession session) {
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        if (userId == null) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                    .body(Map.of("error", "Unauthorized", "message", "Vui lòng đăng nhập!"));
        }

        List<AIChatMessageModel> history;
        if (sessionId != null && !sessionId.trim().isEmpty()) {
            history = chatbotService.getChatHistory(sessionId);
            if (history == null || history.isEmpty()) {
                history = chatbotService.getRecentChatHistory(userId, 40);
            }
        } else {
            history = chatbotService.getRecentChatHistory(userId, 40);
        }

        List<Map<String, Object>> result = new ArrayList<>();
        for (AIChatMessageModel msg : history) {
            Map<String, Object> map = new HashMap<>();
            map.put("chatId", msg.getChatId());
            map.put("role", msg.getMessageRole());
            map.put("content", msg.getMessageContent());
            map.put("sessionId", msg.getSessionId());

            List<ProductModel> products = new ArrayList<>();
            if (msg.getRecommendedProducts() != null && !msg.getRecommendedProducts().trim().isEmpty()) {
                try {
                    JsonArray arr = JsonParser.parseString(msg.getRecommendedProducts()).getAsJsonArray();
                    for (JsonElement el : arr) {
                        int pId = el.getAsInt();
                        ProductModel p = chatbotService.getProductById(pId);
                        if (p != null) products.add(p);
                    }
                } catch (Exception ignored) {}
            }
            map.put("products", products);
            result.add(map);
        }

        return ResponseEntity.ok(result);
    }

    @PostMapping
    public ResponseEntity<?> sendMessage(@RequestBody(required = false) ChatRequestDTO requestDTO,
                                         HttpSession session) {
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        if (userId == null) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                    .body(Map.of("error", "Unauthorized", "message", "Vui lòng đăng nhập để sử dụng tính năng tư vấn AI!"));
        }

        if (requestDTO == null || requestDTO.getMessage() == null || requestDTO.getMessage().trim().isEmpty()) {
            return ResponseEntity.badRequest()
                    .body(Map.of("error", "Bad Request", "message", "Nội dung tin nhắn không được để trống."));
        }

        String sessionId = requestDTO.getSessionId();
        if (sessionId == null || sessionId.trim().isEmpty()) {
            sessionId = (session != null) ? session.getId() : UUID.randomUUID().toString();
        }

        ChatResponseDTO responseDTO = chatbotService.processMessage(userId, sessionId, requestDTO.getMessage().trim());
        return ResponseEntity.ok(responseDTO);
    }
}
