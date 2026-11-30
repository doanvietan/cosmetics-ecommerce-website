package com.javaweb.controller.web;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.google.gson.JsonObject;
import com.javaweb.dao.ICartDAO;
import com.javaweb.dao.IProductDAO;
import com.javaweb.dao.IProductInCartDAO;
import com.javaweb.dto.ProductInCartDTO;
import com.javaweb.model.ProductModel;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class CartController {

    @Autowired
    private IProductInCartDAO productInCartDAO;

    @Autowired
    private ICartDAO cartDAO;

    @Autowired
    private IProductDAO productDAO;

    @GetMapping("/cart")
    public Object handleCartGet(@RequestParam(value = "action", required = false) String action,
                                @RequestParam(value = "productId", required = false) Integer productId,
                                @RequestParam(value = "ajax", required = false) String ajaxParam,
                                HttpServletRequest req,
                                HttpSession session,
                                Model model) throws IOException {
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        boolean isAjax = "XMLHttpRequest".equalsIgnoreCase(req.getHeader("X-Requested-With"))
                || "true".equalsIgnoreCase(ajaxParam);

        if (action != null) {
            if (userId == null) {
                if (isAjax) {
                    return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                            .header("Content-Type", "application/json;charset=UTF-8")
                            .body("{\"success\":false,\"message\":\"Vui lòng đăng nhập!\"}");
                }
                return "redirect:/login";
            }

            if (productId != null) {
                if ("delete".equals(action)) {
                    cartDAO.cartDelete(userId, productId);
                    if (isAjax) {
                        return ResponseEntity.ok()
                                .header("Content-Type", "application/json;charset=UTF-8")
                                .body(buildCartJson(userId, productId, "delete"));
                    }
                    return "redirect:/cart";
                } else if ("inc".equals(action)) {
                    ProductModel prod = productDAO.productFindById(productId);
                    int productQuantity = prod != null ? prod.getProductQuantity() : 999;
                    cartDAO.cartUpdateQuantity(userId, productId, 1, productQuantity);
                    if (isAjax) {
                        return ResponseEntity.ok()
                                .header("Content-Type", "application/json;charset=UTF-8")
                                .body(buildCartJson(userId, productId, "inc"));
                    }
                    return "redirect:/cart";
                } else if ("dec".equals(action)) {
                    ProductModel prod = productDAO.productFindById(productId);
                    int productQuantity = prod != null ? prod.getProductQuantity() : 999;
                    cartDAO.cartUpdateQuantity(userId, productId, -1, productQuantity);
                    if (isAjax) {
                        return ResponseEntity.ok()
                                .header("Content-Type", "application/json;charset=UTF-8")
                                .body(buildCartJson(userId, productId, "dec"));
                    }
                    return "redirect:/cart";
                }
            } else {
                if (isAjax) {
                    return ResponseEntity.badRequest()
                            .header("Content-Type", "application/json;charset=UTF-8")
                            .body("{\"success\":false,\"message\":\"Thiếu mã sản phẩm\"}");
                }
                return "redirect:/cart";
            }
        }

        if (userId != null) {
            model.addAttribute("ProductInCart", productInCartDAO.getProductsInCart(userId));
            return "web/cart";
        } else {
            return "redirect:/login";
        }
    }

    @PostMapping("/cart")
    public Object handleCartPost(@RequestParam(value = "action", required = false) String action,
                                 @RequestParam(value = "productId", required = false) Integer productId,
                                 @RequestParam(value = "ajax", required = false) String ajaxParam,
                                 HttpServletRequest req,
                                 HttpSession session,
                                 Model model) throws IOException {
        return handleCartGet(action, productId, ajaxParam, req, session, model);
    }

    private String buildCartJson(int userId, int targetProductId, String action) {
        List<ProductInCartDTO> items = productInCartDAO.getProductsInCart(userId);
        if (items != null) {
            items.removeIf(item -> {
                if (item.getCartQuantity() <= 0) {
                    cartDAO.cartDelete(userId, item.getProduct().getProductId());
                    return true;
                }
                return false;
            });
        } else {
            items = new ArrayList<>();
        }

        long totalAmount = 0;
        int totalItems = 0;
        int itemQuantity = 0;
        long itemSubtotal = 0;
        boolean itemExists = false;

        for (ProductInCartDTO item : items) {
            long sub = (long) item.getProduct().getProductPrice() * item.getCartQuantity();
            totalAmount += sub;
            totalItems += item.getCartQuantity();
            if (item.getProduct().getProductId() == targetProductId) {
                itemQuantity = item.getCartQuantity();
                itemSubtotal = sub;
                itemExists = true;
            }
        }

        boolean isDeleted = !itemExists || "delete".equals(action);

        JsonObject json = new JsonObject();
        json.addProperty("success", true);
        json.addProperty("action", action);
        json.addProperty("productId", targetProductId);
        json.addProperty("isDeleted", isDeleted);
        json.addProperty("quantity", itemQuantity);
        json.addProperty("subtotal", itemSubtotal);
        json.addProperty("totalAmount", totalAmount);
        json.addProperty("totalItems", totalItems);
        json.addProperty("cartSize", items.size());
        json.addProperty("isEmpty", items.isEmpty());

        return json.toString();
    }
}
