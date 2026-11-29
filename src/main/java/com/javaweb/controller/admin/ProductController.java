package com.javaweb.controller.admin;

import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import javax.inject.Inject;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.javaweb.dao.ICategoryDAO;
import com.javaweb.dao.IProductDAO;
import com.javaweb.model.CategoryModel;
import com.javaweb.model.ProductModel;

@WebServlet(urlPatterns = { "/admin-product" })
public class ProductController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Inject
    private IProductDAO productDAO;

    @Inject
    private ICategoryDAO categoryDAO;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        String categoryIdStr = req.getParameter("categoryId");

        List<ProductModel> products = productDAO.productFindAll();
        List<CategoryModel> categories = categoryDAO.findAllCategory();

        Map<Integer, String> categoryMap = categories.stream()
                .collect(Collectors.toMap(CategoryModel::getCategoryId, CategoryModel::getName, (a, b) -> a));

        if (keyword != null && !keyword.trim().isEmpty()) {
            String lower = keyword.trim().toLowerCase();
            products = products.stream()
                    .filter(p -> (p.getProductName() != null && p.getProductName().toLowerCase().contains(lower))
                            || (p.getProductBrand() != null && p.getProductBrand().toLowerCase().contains(lower)))
                    .collect(Collectors.toList());
            req.setAttribute("keyword", keyword.trim());
        }

        if (categoryIdStr != null && !categoryIdStr.trim().isEmpty()) {
            try {
                int catId = Integer.parseInt(categoryIdStr.trim());
                if (catId > 0) {
                    products = products.stream()
                            .filter(p -> p.getCategoryId() == catId)
                            .collect(Collectors.toList());
                    req.setAttribute("selectedCategoryId", catId);
                }
            } catch (NumberFormatException ignored) {}
        }

        req.setAttribute("Product", products);
        req.setAttribute("categories", categories);
        req.setAttribute("categoryMap", categoryMap);
        req.getRequestDispatcher("/views/admin/product.jsp").forward(req, resp);
    }
}
