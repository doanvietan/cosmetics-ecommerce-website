package com.javaweb.controller.admin;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;

import javax.inject.Inject;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.javaweb.dao.ICategoryDAO;
import com.javaweb.dao.IOrderDAO;
import com.javaweb.dao.IProductDAO;
import com.javaweb.dao.IUserDAO;
import com.javaweb.model.CategoryModel;
import com.javaweb.model.OrderModel;
import com.javaweb.model.ProductModel;
import com.javaweb.model.UserModel;

@WebServlet(urlPatterns = { "/admin", "/admin-dashboard" })
public class AdminDashboardController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Inject
    private IOrderDAO orderDAO;

    @Inject
    private IProductDAO productDAO;

    @Inject
    private IUserDAO userDAO;

    @Inject
    private ICategoryDAO categoryDAO;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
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
            } else if ("processing".equalsIgnoreCase(o.getStatus())) {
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

        req.setAttribute("totalRevenue", totalRevenue);
        req.setAttribute("totalOrders", orders.size());
        req.setAttribute("processingOrders", processingOrders);
        req.setAttribute("completedOrders", completedOrders);
        req.setAttribute("canceledOrders", canceledOrders);

        req.setAttribute("totalProducts", products.size());
        req.setAttribute("lowStockCount", lowStockProducts.size());
        req.setAttribute("lowStockProducts", lowStockProducts);
        req.setAttribute("topSelling", topSelling);

        req.setAttribute("totalUsers", totalUsers);
        req.setAttribute("totalCategories", totalCategories);
        req.setAttribute("recentOrders", recentOrders);

        req.getRequestDispatcher("/views/admin/dashboard.jsp").forward(req, resp);
    }
}
