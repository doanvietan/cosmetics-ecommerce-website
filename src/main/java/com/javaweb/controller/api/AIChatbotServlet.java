package com.javaweb.controller.api;

import java.io.BufferedReader;
import java.io.IOException;
import java.util.UUID;

import javax.inject.Inject;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.javaweb.dto.ChatRequestDTO;
import com.javaweb.dto.ChatResponseDTO;
import com.javaweb.service.ai.ChatbotService;
import com.javaweb.util.JsonUtil;

/**
 * REST API tiếp nhận câu hỏi của người dùng và trả về phản hồi tư vấn mỹ phẩm từ AI
 */
@WebServlet(urlPatterns = { "/api/chatbot" })
public class AIChatbotServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Inject
    private ChatbotService chatbotService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("application/json;charset=UTF-8");
        resp.setCharacterEncoding("UTF-8");

        HttpSession session = req.getSession(false);
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;

        if (userId == null) {
            resp.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            resp.getWriter().write("{\"error\": \"Unauthorized\", \"message\": \"Vui lòng đăng nhập!\"}");
            return;
        }

        String sessionId = req.getParameter("sessionId");
        java.util.List<com.javaweb.model.AIChatMessageModel> history;
        if (sessionId != null && !sessionId.trim().isEmpty()) {
            history = chatbotService.getChatHistory(sessionId);
            // Nếu tìm theo sessionId mà chưa có (ví dụ đổi máy hoặc reset browser), tải theo userId
            if (history == null || history.isEmpty()) {
                history = chatbotService.getRecentChatHistory(userId, 40);
            }
        } else {
            history = chatbotService.getRecentChatHistory(userId, 40);
        }

        // Lấy sessionId gần nhất của user nếu có để client đồng bộ
        String activeSessionId = sessionId;
        if (!history.isEmpty()) {
            activeSessionId = history.get(history.size() - 1).getSessionId();
        }

        // Chuyển đổi thành DTO có đính kèm danh sách sản phẩm gợi ý
        java.util.List<java.util.Map<String, Object>> result = new java.util.ArrayList<>();
        for (com.javaweb.model.AIChatMessageModel msg : history) {
            java.util.Map<String, Object> map = new java.util.HashMap<>();
            map.put("chatId", msg.getChatId());
            map.put("role", msg.getMessageRole());
            map.put("content", msg.getMessageContent());
            map.put("sessionId", msg.getSessionId());

            java.util.List<com.javaweb.model.ProductModel> products = new java.util.ArrayList<>();
            if (msg.getRecommendedProducts() != null && !msg.getRecommendedProducts().trim().isEmpty()) {
                try {
                    com.google.gson.JsonArray arr = com.google.gson.JsonParser.parseString(msg.getRecommendedProducts()).getAsJsonArray();
                    for (com.google.gson.JsonElement el : arr) {
                        int pId = el.getAsInt();
                        com.javaweb.model.ProductModel p = chatbotService.getProductById(pId);
                        if (p != null) products.add(p);
                    }
                } catch (Exception ignored) {}
            }
            map.put("products", products);
            result.add(map);
        }

        resp.setStatus(HttpServletResponse.SC_OK);
        resp.getWriter().write(JsonUtil.toJson(result));
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("application/json;charset=UTF-8");
        resp.setCharacterEncoding("UTF-8");

        // Kiểm tra phiên đăng nhập của người dùng
        HttpSession session = req.getSession(false);
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;

        if (userId == null) {
            resp.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            resp.getWriter().write("{\"error\": \"Unauthorized\", \"message\": \"Vui lòng đăng nhập để sử dụng tính năng tư vấn AI!\"}");
            return;
        }

        // Đọc chuỗi JSON từ Request Body
        StringBuilder sb = new StringBuilder();
        try (BufferedReader reader = req.getReader()) {
            String line;
            while ((line = reader.readLine()) != null) {
                sb.append(line);
            }
        }

        String jsonBody = sb.toString();
        ChatRequestDTO requestDTO = JsonUtil.fromJson(jsonBody, ChatRequestDTO.class);

        if (requestDTO == null || requestDTO.getMessage() == null || requestDTO.getMessage().trim().isEmpty()) {
            resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            resp.getWriter().write("{\"error\": \"Bad Request\", \"message\": \"Nội dung tin nhắn không được để trống.\"}");
            return;
        }

        // Xác định mã sessionId (lấy từ DTO, Session ID hoặc sinh UUID)
        String sessionId = requestDTO.getSessionId();
        if (sessionId == null || sessionId.trim().isEmpty()) {
            sessionId = (session != null) ? session.getId() : UUID.randomUUID().toString();
        }

        // Xử lý tin nhắn và nhận phản hồi từ AI Chatbot
        ChatResponseDTO responseDTO = chatbotService.processMessage(userId, sessionId, requestDTO.getMessage().trim());

        // Trả kết quả JSON về cho Client
        resp.setStatus(HttpServletResponse.SC_OK);
        resp.getWriter().write(JsonUtil.toJson(responseDTO));
    }
}
