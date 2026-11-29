package com.javaweb.controller.admin;

import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

import javax.inject.Inject;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.javaweb.dao.IOrderDAO;
import com.javaweb.model.OrderModel;

@WebServlet(urlPatterns = { "/admin-order" })
public class OrderController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Inject
    private IOrderDAO orderDAO;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String filterStatus = req.getParameter("status");
        String searchOrderId = req.getParameter("orderId");

        List<OrderModel> orders = orderDAO.getAllOrders();

        if (orders != null && filterStatus != null && !filterStatus.trim().isEmpty() && !"all".equalsIgnoreCase(filterStatus)) {
            orders = orders.stream()
                    .filter(o -> filterStatus.equalsIgnoreCase(o.getStatus()))
                    .collect(Collectors.toList());
            req.setAttribute("selectedStatus", filterStatus);
        }

        if (orders != null && searchOrderId != null && !searchOrderId.trim().isEmpty()) {
            try {
                int searchId = Integer.parseInt(searchOrderId.trim());
                orders = orders.stream()
                        .filter(o -> o.getOrderId() == searchId || o.getUserId() == searchId)
                        .collect(Collectors.toList());
                req.setAttribute("searchOrderId", searchOrderId.trim());
            } catch (NumberFormatException ignored) {}
        }

        req.setAttribute("Order", orders);
        req.getRequestDispatcher("/views/admin/order.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String orderIdStr = req.getParameter("orderId");
        String action = req.getParameter("action");

        if (orderIdStr != null && !orderIdStr.trim().isEmpty()) {
            try {
                int orderId = Integer.parseInt(orderIdStr.trim());
                if ("confirm".equalsIgnoreCase(action)) {
                    orderDAO.updateOrderStatus(orderId, "completed");
                } else if ("cancel".equalsIgnoreCase(action)) {
                    orderDAO.updateOrderStatus(orderId, "canceled");
                } else if ("reset".equalsIgnoreCase(action)) {
                    orderDAO.updateOrderStatus(orderId, "processing");
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
        resp.sendRedirect("admin-order");
    }
}
