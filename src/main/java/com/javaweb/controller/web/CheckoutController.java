package com.javaweb.controller.web;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.javaweb.dao.ICartDAO;
import com.javaweb.dao.IOrderDAO;
import com.javaweb.dao.IOrderItemDAO;
import com.javaweb.dao.IProductDAO;
import com.javaweb.dao.IProductInCartDAO;
import com.javaweb.dao.IUserDAO;
import com.javaweb.dto.ProductInCartDTO;

import jakarta.servlet.http.HttpSession;

@Controller
public class CheckoutController {

    @Autowired
    private IUserDAO userDAO;

    @Autowired
    private IProductInCartDAO productInCartDAO;

    @Autowired
    private IOrderDAO orderDAO;

    @Autowired
    private IOrderItemDAO orderItemDAO;

    @Autowired
    private ICartDAO cartDAO;

    @Autowired
    private IProductDAO productDAO;

    @GetMapping("/checkout")
    public String showCheckout(HttpSession session, Model model) {
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        if (userId != null) {
            model.addAttribute("User", userDAO.findById(userId));
            model.addAttribute("ProductInCart", productInCartDAO.getProductsInCart(userId));
            return "web/checkout";
        }
        return "redirect:/login";
    }

    @PostMapping("/checkout")
    public String processCheckout(@RequestParam(value = "payment-method", defaultValue = "COD") String paymentMethod,
                                  HttpSession session) {
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        if (userId != null) {
            List<ProductInCartDTO> cartItems = productInCartDAO.getProductsInCart(userId);
            long totalAmount = 0;
            for (ProductInCartDTO item : cartItems) {
                totalAmount += (long) item.getCartQuantity() * item.getProduct().getProductPrice();
            }
            int orderId = orderDAO.insertOrder(userId, totalAmount, paymentMethod);

            for (ProductInCartDTO item : cartItems) {
                orderItemDAO.insertOrderItem(orderId, item.getProduct().getProductId(), item.getCartQuantity(), item.getProduct().getProductPrice());
                productDAO.updateProductQuantity(item.getProduct().getProductId(), item.getCartQuantity());
            }
            cartDAO.clearCart(userId);

            return "redirect:/order";
        }
        return "redirect:/login";
    }
}
