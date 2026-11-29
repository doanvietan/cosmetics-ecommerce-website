package com.javaweb.controller.api;

import java.io.IOException;

import javax.inject.Inject;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.javaweb.dto.RecommendationDTO;
import com.javaweb.service.recommendation.RecommendationService;
import com.javaweb.util.JsonUtil;

/**
 * REST API cung cấp danh sách sản phẩm gợi ý thông minh (trang chủ và sản phẩm tương tự)
 */
@WebServlet(urlPatterns = { "/api/recommendations" })
public class AIRecommendationServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Inject
    private RecommendationService recommendationService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("application/json;charset=UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String type = req.getParameter("type");

        if ("similar".equalsIgnoreCase(type)) {
            String productIdStr = req.getParameter("productId");
            if (productIdStr == null || productIdStr.trim().isEmpty()) {
                resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                resp.getWriter().write("{\"error\": \"Bad Request\", \"message\": \"Thiếu tham số productId cho gợi ý sản phẩm tương tự.\"}");
                return;
            }

            try {
                int productId = Integer.parseInt(productIdStr.trim());
                RecommendationDTO dto = recommendationService.getSimilarProducts(productId);
                resp.setStatus(HttpServletResponse.SC_OK);
                resp.getWriter().write(JsonUtil.toJson(dto));
            } catch (NumberFormatException e) {
                resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                resp.getWriter().write("{\"error\": \"Bad Request\", \"message\": \"productId không hợp lệ.\"}");
            }
        } else {
            // Mặc định là gợi ý cho trang chủ (type=home hoặc không truyền type)
            HttpSession session = req.getSession(false);
            int userId = 0;
            if (session != null && session.getAttribute("userId") instanceof Integer) {
                userId = (Integer) session.getAttribute("userId");
            }

            RecommendationDTO dto = recommendationService.getHomeRecommendations(userId);
            resp.setStatus(HttpServletResponse.SC_OK);
            resp.getWriter().write(JsonUtil.toJson(dto));
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("application/json;charset=UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String action = req.getParameter("action");
        if ("click".equalsIgnoreCase(action)) {
            HttpSession session = req.getSession(false);
            int userId = 0;
            if (session != null && session.getAttribute("userId") instanceof Integer) {
                userId = (Integer) session.getAttribute("userId");
            }

            try {
                int logId = Integer.parseInt(req.getParameter("logId"));
                int productId = Integer.parseInt(req.getParameter("productId"));
                recommendationService.logClick(userId, logId, productId);
                resp.setStatus(HttpServletResponse.SC_OK);
                resp.getWriter().write("{\"success\": true, \"message\": \"Đã ghi nhận tương tác click.\"}");
            } catch (Exception e) {
                resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                resp.getWriter().write("{\"error\": \"Bad Request\", \"message\": \"logId hoặc productId không hợp lệ.\"}");
            }
        } else {
            resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            resp.getWriter().write("{\"error\": \"Unsupported action\"}");
        }
    }
}
