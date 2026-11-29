package com.javaweb.controller.web;

import java.io.IOException;
import java.util.List;

import javax.inject.Inject;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.javaweb.dao.IUserBehaviorDAO;
import com.javaweb.dao.IWishlistDAO;
import com.javaweb.model.ProductModel;
import com.javaweb.model.UserBehaviorModel;

/**
 * Controller quản lý danh sách sản phẩm yêu thích (Wishlist) của người dùng
 */
@WebServlet(urlPatterns = { "/wishlist" })
public class WishlistController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Inject
    private IWishlistDAO wishlistDAO;

    @Inject
    private IUserBehaviorDAO userBehaviorDAO;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;

        boolean isAjax = "XMLHttpRequest".equalsIgnoreCase(req.getHeader("X-Requested-With"))
                || "true".equalsIgnoreCase(req.getParameter("ajax"));

        if (userId == null) {
            if (isAjax) {
                resp.setContentType("application/json;charset=UTF-8");
                resp.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                resp.getWriter().write("{\"success\":false,\"message\":\"Vui lòng đăng nhập để lưu sản phẩm yêu thích!\"}");
                return;
            }
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");

        if ("add".equalsIgnoreCase(action)) {
            handleAddWishlist(req, resp, userId, isAjax);
        } else if ("remove".equalsIgnoreCase(action) || "delete".equalsIgnoreCase(action)) {
            handleRemoveWishlist(req, resp, userId, isAjax);
        } else {
            // Mặc định: tải danh sách sản phẩm yêu thích và chuyển tiếp đến JSP
            List<ProductModel> wishlistProducts = wishlistDAO.findByUserId(userId);
            req.setAttribute("wishlistProducts", wishlistProducts);
            req.getRequestDispatcher("/views/web/wishlist.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        HttpSession session = req.getSession(false);
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;

        boolean isAjax = "XMLHttpRequest".equalsIgnoreCase(req.getHeader("X-Requested-With"))
                || "true".equalsIgnoreCase(req.getParameter("ajax"));

        if (userId == null) {
            if (isAjax) {
                resp.setContentType("application/json;charset=UTF-8");
                resp.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                resp.getWriter().write("{\"success\":false,\"message\":\"Vui lòng đăng nhập để lưu sản phẩm yêu thích!\"}");
                return;
            }
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        handleAddWishlist(req, resp, userId, isAjax);
    }

    private void handleAddWishlist(HttpServletRequest req, HttpServletResponse resp, int userId, boolean isAjax) throws IOException {
        String productIdStr = req.getParameter("productId");
        int productId = 0;
        if (productIdStr != null && !productIdStr.trim().isEmpty()) {
            try {
                productId = Integer.parseInt(productIdStr.trim());
                wishlistDAO.insert(userId, productId);

                // Ghi nhận hành vi tương tác wishlist
                userBehaviorDAO.insert(new UserBehaviorModel(userId, productId, "wishlist", "added"));
            } catch (NumberFormatException e) {
                System.err.println("[WishlistController] productId không hợp lệ: " + productIdStr);
            }
        }

        if (isAjax) {
            resp.setContentType("application/json;charset=UTF-8");
            resp.getWriter().write("{\"success\":true,\"action\":\"add\",\"productId\":" + productId + ",\"message\":\"Đã thêm vào danh sách yêu thích!\"}");
            return;
        }

        String redirect = req.getParameter("redirect");
        if (redirect != null && !redirect.trim().isEmpty()) {
            resp.sendRedirect(redirect.trim());
        } else {
            resp.sendRedirect(req.getContextPath() + "/wishlist");
        }
    }

    private void handleRemoveWishlist(HttpServletRequest req, HttpServletResponse resp, int userId, boolean isAjax) throws IOException {
        String productIdStr = req.getParameter("productId");
        int productId = 0;
        if (productIdStr != null && !productIdStr.trim().isEmpty()) {
            try {
                productId = Integer.parseInt(productIdStr.trim());
                wishlistDAO.delete(userId, productId);
            } catch (NumberFormatException e) {
                System.err.println("[WishlistController] productId không hợp lệ: " + productIdStr);
            }
        }

        if (isAjax) {
            resp.setContentType("application/json;charset=UTF-8");
            resp.getWriter().write("{\"success\":true,\"action\":\"remove\",\"productId\":" + productId + ",\"message\":\"Đã xóa khỏi danh sách yêu thích!\"}");
            return;
        }

        resp.sendRedirect(req.getContextPath() + "/wishlist");
    }
}
