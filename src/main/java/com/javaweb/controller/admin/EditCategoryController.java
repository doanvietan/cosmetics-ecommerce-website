package com.javaweb.controller.admin;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.javaweb.dao.ICategoryDAO;
import com.javaweb.model.CategoryModel;

@Controller
public class EditCategoryController {

    @Autowired
    private ICategoryDAO categoryDAO;

    @GetMapping({"/admin-edit-category", "/admin-editcategory"})
    public String showEditCategory(@RequestParam(value = "action", required = false) String action,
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

        if ("edit".equalsIgnoreCase(action) && categoryId != null) {
            CategoryModel category = categoryDAO.findById(categoryId);
            model.addAttribute("category", category);
        }

        return "admin/editcategory";
    }

    @PostMapping({"/admin-edit-category", "/admin-editcategory"})
    public String saveCategory(@RequestParam(value = "categoryId", required = false) Integer categoryId,
                               @RequestParam("name") String name,
                               @RequestParam(value = "description", required = false) String description) {
        CategoryModel category = new CategoryModel();
        category.setName(name);
        category.setDescription(description);

        if (categoryId != null && categoryId > 0) {
            category.setCategoryId(categoryId);
            categoryDAO.updateCategory(category);
        } else {
            categoryDAO.insertCategory(category);
        }

        return "redirect:/admin-category";
    }
}
