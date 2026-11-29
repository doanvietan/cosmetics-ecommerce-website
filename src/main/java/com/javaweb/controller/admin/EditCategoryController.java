package com.javaweb.controller.admin;

import java.io.IOException;

import javax.inject.Inject;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.javaweb.dao.ICategoryDAO;
import com.javaweb.model.CategoryModel;

@WebServlet(urlPatterns = { "/admin-edit-category" })
public class EditCategoryController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Inject
    private ICategoryDAO categoryDAO;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        String categoryIdStr = req.getParameter("categoryId");

        if ("delete".equalsIgnoreCase(action) && categoryIdStr != null) {
            try {
                int categoryId = Integer.parseInt(categoryIdStr.trim());
                categoryDAO.deleteCategory(categoryId);
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
            resp.sendRedirect("admin-category");
            return;
        }

        if ("edit".equalsIgnoreCase(action) && categoryIdStr != null) {
            try {
                int categoryId = Integer.parseInt(categoryIdStr.trim());
                CategoryModel category = categoryDAO.findById(categoryId);
                req.setAttribute("category", category);
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }

        req.getRequestDispatcher("/views/admin/editcategory.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String categoryIdStr = req.getParameter("categoryId");
        String name = req.getParameter("name");
        String description = req.getParameter("description");

        CategoryModel category = new CategoryModel();
        category.setName(name);
        category.setDescription(description);

        if (categoryIdStr != null && !categoryIdStr.trim().isEmpty()) {
            try {
                int categoryId = Integer.parseInt(categoryIdStr.trim());
                if (categoryId > 0) {
                    category.setCategoryId(categoryId);
                    categoryDAO.updateCategory(category);
                } else {
                    categoryDAO.insertCategory(category);
                }
            } catch (NumberFormatException e) {
                categoryDAO.insertCategory(category);
            }
        } else {
            categoryDAO.insertCategory(category);
        }

        resp.sendRedirect("admin-category");
    }
}
