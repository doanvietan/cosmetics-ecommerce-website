package com.javaweb.controller.admin;

import java.util.List;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.javaweb.dao.IOrderDAO;
import com.javaweb.model.OrderModel;

@Controller("adminOrderController")
public class OrderController {

    @Autowired
    private IOrderDAO orderDAO;

    @GetMapping({"/admin-order", "/admin/orders"})
    public String listOrders(@RequestParam(value = "status", required = false) String filterStatus,
                             @RequestParam(value = "orderId", required = false) String searchOrderId,
                             Model model) {
        List<OrderModel> orders = orderDAO.getAllOrders();

        if (orders != null && filterStatus != null && !filterStatus.trim().isEmpty() && !"all".equalsIgnoreCase(filterStatus)) {
            orders = orders.stream()
                    .filter(o -> filterStatus.equalsIgnoreCase(o.getStatus()))
                    .collect(Collectors.toList());
            model.addAttribute("selectedStatus", filterStatus);
        }

        if (orders != null && searchOrderId != null && !searchOrderId.trim().isEmpty()) {
            try {
                int searchId = Integer.parseInt(searchOrderId.trim());
                orders = orders.stream()
                        .filter(o -> o.getOrderId() == searchId || o.getUserId() == searchId)
                        .collect(Collectors.toList());
                model.addAttribute("searchOrderId", searchOrderId.trim());
            } catch (NumberFormatException ignored) {}
        }

        model.addAttribute("Order", orders);
        return "admin/order";
    }

    @PostMapping({"/admin-order", "/admin/orders"})
    public String updateOrderStatus(@RequestParam("orderId") int orderId,
                                    @RequestParam("action") String action) {
        if ("confirm".equalsIgnoreCase(action)) {
            orderDAO.updateOrderStatus(orderId, "completed");
        } else if ("cancel".equalsIgnoreCase(action)) {
            orderDAO.updateOrderStatus(orderId, "canceled");
        } else if ("reset".equalsIgnoreCase(action)) {
            orderDAO.updateOrderStatus(orderId, "processing");
        }
        return "redirect:/admin-order";
    }
}
