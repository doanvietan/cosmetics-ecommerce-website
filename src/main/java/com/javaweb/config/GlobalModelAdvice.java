package com.javaweb.config;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;

import com.javaweb.dao.ICartDAO;

import jakarta.servlet.http.HttpSession;

/**
 * Cung cấp các thuộc tính dùng chung cho toàn bộ trang web (VD: số lượng sản phẩm trong giỏ hàng trên Header)
 */
@ControllerAdvice
public class GlobalModelAdvice {

    @Autowired
    private ICartDAO cartDAO;

    @ModelAttribute("cartItemCount")
    public int populateCartItemCount(HttpSession session) {
        if (session == null) {
            return 0;
        }
        Object userIdObj = session.getAttribute("userId");
        if (userIdObj instanceof Integer) {
            try {
                return cartDAO.getCartTotalQuantity((Integer) userIdObj);
            } catch (Exception e) {
                return 0;
            }
        }
        return 0;
    }
}
