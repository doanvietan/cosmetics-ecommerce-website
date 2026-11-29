package com.javaweb.filter;

import java.io.IOException;
import java.util.concurrent.CompletableFuture;

import javax.inject.Inject;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import com.javaweb.service.behavior.UserBehaviorService;

/**
 * Filter tự động ghi nhận hành vi xem sản phẩm (view) khi người dùng truy cập trang chi tiết sản phẩm
 */
@WebFilter(urlPatterns = { "/single-product" })
public class UserBehaviorFilter implements Filter {

    @Inject
    private UserBehaviorService userBehaviorService;

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;

        // Chỉ theo dõi khi phương thức là GET (xem trang)
        if ("GET".equalsIgnoreCase(httpRequest.getMethod())) {
            HttpSession session = httpRequest.getSession(false);
            if (session != null) {
                Object userIdObj = session.getAttribute("userId");
                String productIdStr = httpRequest.getParameter("productId");

                if (userIdObj instanceof Integer && productIdStr != null && !productIdStr.trim().isEmpty()) {
                    try {
                        int userId = (Integer) userIdObj;
                        int productId = Integer.parseInt(productIdStr.trim());

                        // Ghi nhận hành vi bất đồng bộ để không làm chậm thời gian tải trang của người dùng
                        CompletableFuture.runAsync(() -> {
                            try {
                                if (userBehaviorService != null) {
                                    userBehaviorService.trackBehavior(userId, productId, "view", "view_details");
                                }
                            } catch (Exception e) {
                                System.err.println("[UserBehaviorFilter] Lỗi ghi nhận view bất đồng bộ: " + e.getMessage());
                            }
                        });
                    } catch (NumberFormatException ignored) {
                        // Bỏ qua nếu productId không phải là số hợp lệ
                    }
                }
            }
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
    }
}
