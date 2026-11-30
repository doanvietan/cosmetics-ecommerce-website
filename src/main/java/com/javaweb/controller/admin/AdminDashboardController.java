package com.javaweb.controller.admin;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.javaweb.dao.ICategoryDAO;
import com.javaweb.dao.IOrderDAO;
import com.javaweb.dao.IProductDAO;
import com.javaweb.dao.IUserDAO;
import com.javaweb.model.CategoryModel;
import com.javaweb.model.OrderModel;
import com.javaweb.model.ProductModel;
import com.javaweb.model.UserModel;

@Controller
public class AdminDashboardController {

    @Autowired
    private IOrderDAO orderDAO;

    @Autowired
    private IProductDAO productDAO;

    @Autowired
    private IUserDAO userDAO;

    @Autowired
    private ICategoryDAO categoryDAO;

    @GetMapping({"/admin", "/admin-dashboard"})
    public String showDashboard(Model model) {
        List<OrderModel> orders = orderDAO.getAllOrders();
        if (orders == null) {
            orders = new ArrayList<>();
        }

        long totalRevenue = 0;
        int processingOrders = 0;
        int completedOrders = 0;
        int canceledOrders = 0;

        for (OrderModel o : orders) {
            if ("completed".equalsIgnoreCase(o.getStatus())) {
                totalRevenue += o.getTotalAmount();
                completedOrders++;
            } else if ("processing".equalsIgnoreCase(o.getStatus()) || "pending".equalsIgnoreCase(o.getStatus())) {
                processingOrders++;
            } else if ("canceled".equalsIgnoreCase(o.getStatus())) {
                canceledOrders++;
            }
        }

        List<ProductModel> products = productDAO.productFindAll();
        if (products == null) {
            products = new ArrayList<>();
        }

        List<ProductModel> lowStockProducts = products.stream()
                .filter(p -> p.getProductQuantity() < 10)
                .collect(Collectors.toList());

        List<ProductModel> topSelling = products.stream()
                .sorted(Comparator.comparingInt(ProductModel::getProductSoldQuantity).reversed())
                .limit(5)
                .collect(Collectors.toList());

        List<UserModel> users = userDAO.findAllUser();
        int totalUsers = (users != null) ? users.size() : 0;

        List<CategoryModel> categories = categoryDAO.findAllCategory();
        int totalCategories = (categories != null) ? categories.size() : 0;

        List<OrderModel> recentOrders = orders.stream()
                .limit(5)
                .collect(Collectors.toList());

        model.addAttribute("totalRevenue", totalRevenue);
        model.addAttribute("totalOrders", orders.size());
        model.addAttribute("processingOrders", processingOrders);
        model.addAttribute("completedOrders", completedOrders);
        model.addAttribute("canceledOrders", canceledOrders);

        model.addAttribute("totalProducts", products.size());
        model.addAttribute("lowStockCount", lowStockProducts.size());
        model.addAttribute("lowStockProducts", lowStockProducts);
        model.addAttribute("topSelling", topSelling);

        model.addAttribute("totalUsers", totalUsers);
        model.addAttribute("totalCategories", totalCategories);
        model.addAttribute("recentOrders", recentOrders);

        return "admin/dashboard";
    }
}
