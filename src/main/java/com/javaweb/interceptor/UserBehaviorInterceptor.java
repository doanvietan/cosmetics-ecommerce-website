package com.javaweb.interceptor;

import java.util.concurrent.CompletableFuture;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import com.javaweb.service.behavior.UserBehaviorService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@Component
public class UserBehaviorInterceptor implements HandlerInterceptor {

    @Autowired
    private UserBehaviorService userBehaviorService;

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        if ("GET".equalsIgnoreCase(request.getMethod())) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                Object userIdObj = session.getAttribute("userId");
                String productIdStr = request.getParameter("productId");

                if (userIdObj instanceof Integer && productIdStr != null && !productIdStr.trim().isEmpty()) {
                    try {
                        int userId = (Integer) userIdObj;
                        int productId = Integer.parseInt(productIdStr.trim());

                        CompletableFuture.runAsync(() -> {
                            try {
                                if (userBehaviorService != null) {
                                    userBehaviorService.trackBehavior(userId, productId, "view", "view_details");
                                }
                            } catch (Exception e) {
                                System.err.println("[UserBehaviorInterceptor] Lỗi ghi nhận view bất đồng bộ: " + e.getMessage());
                            }
                        });
                    } catch (NumberFormatException ignored) {}
                }
            }
        }
        return true;
    }
}
