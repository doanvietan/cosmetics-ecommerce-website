package com.javaweb.controller.web;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.javaweb.dao.IUserBehaviorDAO;
import com.javaweb.dao.IWishlistDAO;
import com.javaweb.model.ProductModel;
import com.javaweb.model.UserBehaviorModel;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class WishlistController {

    @Autowired
    private IWishlistDAO wishlistDAO;

    @Autowired
    private IUserBehaviorDAO userBehaviorDAO;

    @GetMapping("/wishlist")
    public Object handleWishlistGet(@RequestParam(value = "action", required = false) String action,
                                   @RequestParam(value = "productId", required = false) Integer productId,
                                   @RequestParam(value = "redirect", required = false) String redirect,
                                   @RequestParam(value = "ajax", required = false) String ajaxParam,
                                   HttpServletRequest req,
                                   HttpSession session,
                                   Model model) {
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        boolean isAjax = "XMLHttpRequest".equalsIgnoreCase(req.getHeader("X-Requested-With"))
                || "true".equalsIgnoreCase(ajaxParam);

        if (userId == null) {
            if (isAjax) {
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                        .header("Content-Type", "application/json;charset=UTF-8")
                        .body("{\"success\":false,\"message\":\"Vui lòng đăng nhập để lưu sản phẩm yêu thích!\"}");
            }
            return "redirect:/login";
        }

        if ("add".equalsIgnoreCase(action)) {
            if (productId != null) {
                wishlistDAO.insert(userId, productId);
                userBehaviorDAO.insert(new UserBehaviorModel(userId, productId, "wishlist", "added"));
            }
            if (isAjax) {
                return ResponseEntity.ok()
                        .header("Content-Type", "application/json;charset=UTF-8")
                        .body("{\"success\":true,\"action\":\"add\",\"productId\":" + productId + ",\"message\":\"Đã thêm vào danh sách yêu thích!\"}");
            }
            if (redirect != null && !redirect.trim().isEmpty()) {
                return "redirect:" + redirect.trim();
            }
            return "redirect:/wishlist";
        } else if ("remove".equalsIgnoreCase(action) || "delete".equalsIgnoreCase(action)) {
            if (productId != null) {
                wishlistDAO.delete(userId, productId);
            }
            if (isAjax) {
                return ResponseEntity.ok()
                        .header("Content-Type", "application/json;charset=UTF-8")
                        .body("{\"success\":true,\"action\":\"remove\",\"productId\":" + productId + ",\"message\":\"Đã xóa khỏi danh sách yêu thích!\"}");
            }
            return "redirect:/wishlist";
        } else {
            List<ProductModel> wishlistProducts = wishlistDAO.findByUserId(userId);
            model.addAttribute("wishlistProducts", wishlistProducts);
            return "web/wishlist";
        }
    }

    @PostMapping("/wishlist")
    public Object handleWishlistPost(@RequestParam(value = "productId", required = false) Integer productId,
                                    @RequestParam(value = "redirect", required = false) String redirect,
                                    @RequestParam(value = "ajax", required = false) String ajaxParam,
                                    HttpServletRequest req,
                                    HttpSession session,
                                    Model model) {
        return handleWishlistGet("add", productId, redirect, ajaxParam, req, session, model);
    }
}
