package com.javaweb.controller.admin;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.javaweb.dao.ICategoryDAO;
import com.javaweb.dao.IProductDAO;
import com.javaweb.model.CategoryModel;
import com.javaweb.model.ProductModel;

@Controller
public class ProductController {

    @Autowired
    private IProductDAO productDAO;

    @Autowired
    private ICategoryDAO categoryDAO;

    @GetMapping({"/admin-product", "/admin/products"})
    public String listProducts(@RequestParam(value = "keyword", required = false) String keyword,
                               @RequestParam(value = "categoryId", required = false) String categoryIdStr,
                               Model model) {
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
            model.addAttribute("keyword", keyword.trim());
        }

        if (categoryIdStr != null && !categoryIdStr.trim().isEmpty()) {
            try {
                int catId = Integer.parseInt(categoryIdStr.trim());
                if (catId > 0) {
                    products = products.stream()
                            .filter(p -> p.getCategoryId() == catId)
                            .collect(Collectors.toList());
                    model.addAttribute("selectedCategoryId", catId);
                }
            } catch (NumberFormatException ignored) {}
        }

        model.addAttribute("Product", products);
        model.addAttribute("categories", categories);
        model.addAttribute("categoryMap", categoryMap);
        return "admin/product";
    }
}
