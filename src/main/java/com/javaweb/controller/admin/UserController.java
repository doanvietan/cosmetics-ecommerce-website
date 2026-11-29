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

import com.javaweb.dao.IUserDAO;
import com.javaweb.model.UserModel;

@WebServlet(urlPatterns = { "/admin-user" })
public class UserController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Inject
    private IUserDAO userDAO;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String userIdStr = req.getParameter("userId");
        String action = req.getParameter("action");
        String keyword = req.getParameter("keyword");

        if ("delete".equalsIgnoreCase(action) && userIdStr != null) {
            try {
                int userId = Integer.parseInt(userIdStr.trim());
                userDAO.deleteUser(userId);
                resp.sendRedirect("admin-user");
                return;
            } catch (NumberFormatException e) {
                req.setAttribute("error", "ID người dùng không hợp lệ.");
            }
        }

        List<UserModel> users = userDAO.findAllUser();
        if (users != null && keyword != null && !keyword.trim().isEmpty()) {
            String lower = keyword.trim().toLowerCase();
            users = users.stream()
                    .filter(u -> (u.getUserName() != null && u.getUserName().toLowerCase().contains(lower))
                            || (u.getEmail() != null && u.getEmail().toLowerCase().contains(lower))
                            || (u.getPhoneNumber() != null && u.getPhoneNumber().contains(lower)))
                    .collect(Collectors.toList());
            req.setAttribute("keyword", keyword.trim());
        }

        req.setAttribute("UserList", users);
        req.getRequestDispatcher("/views/admin/user.jsp").forward(req, resp);
    }
}
