package com.javaweb.controller.web;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.javaweb.dao.IOrderDAO;
import com.javaweb.model.OrderModel;

import jakarta.servlet.http.HttpSession;

@Controller
public class OrderController {

    @Autowired
    private IOrderDAO orderDAO;

    @GetMapping("/order")
    public String showOrders(HttpSession session, Model model) {
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        if (userId != null) {
            List<OrderModel> orders = orderDAO.getOrdersByUserId(userId);
            model.addAttribute("Order", orders);
        }
        return "web/order";
    }
}
