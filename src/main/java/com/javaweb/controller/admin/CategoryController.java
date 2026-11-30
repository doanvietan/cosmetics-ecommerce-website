package com.javaweb.controller.admin;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.javaweb.dao.ICategoryDAO;

@Controller
public class CategoryController {

    @Autowired
    private ICategoryDAO categoryDAO;

    @GetMapping({"/admin-category", "/admin/categories"})
    public String listCategories(@RequestParam(value = "action", required = false) String action,
                                 @RequestParam(value = "categoryId", required = false) Integer categoryId,
                                 Model model) {
        if ("delete".equalsIgnoreCase(action) && categoryId != null) {
            try {
                categoryDAO.deleteCategory(categoryId);
            } catch (Exception e) {
                e.printStackTrace();
            }
            return "redirect:/admin-category";
        }

        model.addAttribute("Category", categoryDAO.findAllCategory());
        return "admin/category";
    }
}
