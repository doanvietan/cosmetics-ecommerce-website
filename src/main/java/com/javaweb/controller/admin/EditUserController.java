package com.javaweb.controller.admin;

import java.io.IOException;

import javax.inject.Inject;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.javaweb.dao.IUserDAO;
import com.javaweb.model.UserModel;
import com.javaweb.util.PasswordUtil;

@WebServlet(urlPatterns = { "/admin-edit-user" })
public class EditUserController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Inject
    private IUserDAO userDAO;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String userIdStr = req.getParameter("userId");
        if (userIdStr == null) {
            userIdStr = req.getParameter("userIdd"); // hỗ trợ link cũ nếu có
        }
        String action = req.getParameter("action");

        if ("delete".equalsIgnoreCase(action) && userIdStr != null) {
            try {
                int userId = Integer.parseInt(userIdStr.trim());
                userDAO.deleteUser(userId);
                resp.sendRedirect("admin-user");
                return;
            } catch (NumberFormatException e) {
                req.setAttribute("error", "ID người dùng không hợp lệ.");
            }
        } else if ("edit".equalsIgnoreCase(action) && userIdStr != null) {
            try {
                int userId = Integer.parseInt(userIdStr.trim());
                UserModel user = userDAO.findById(userId);
                req.setAttribute("user", user);
                req.setAttribute("userId", userId);
            } catch (NumberFormatException e) {
                req.setAttribute("error", "ID người dùng không hợp lệ.");
            }
        }

        req.getRequestDispatcher("/views/admin/edituser.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String userIdStr = req.getParameter("userId");
        if (userIdStr == null || userIdStr.isEmpty()) {
            userIdStr = req.getParameter("userIdd");
        }

        String userName = req.getParameter("userName");
        String email = req.getParameter("email");
        String rawPassword = req.getParameter("passWord");
        String phoneNumber = req.getParameter("phoneNumber");
        String address = req.getParameter("address");
        String role = req.getParameter("role");

        int userId = 0;
        try {
            if (userIdStr != null && !userIdStr.trim().isEmpty()) {
                userId = Integer.parseInt(userIdStr.trim());
            }
        } catch (NumberFormatException ignored) {}

        UserModel user = new UserModel();
        user.setUserName(userName);
        user.setEmail(email);
        user.setPhoneNumber(phoneNumber);
        user.setAddress(address);
        user.setRole(role != null ? role : "user");

        if (userId > 0) {
            user.setUserId(userId);
            UserModel existingUser = userDAO.findById(userId);
            if (rawPassword != null && !rawPassword.trim().isEmpty()) {
                user.setPassWord(PasswordUtil.hashPassword(rawPassword.trim()));
            } else if (existingUser != null) {
                user.setPassWord(existingUser.getPassWord()); // Giữ nguyên mật khẩu cũ
            }
            userDAO.updateUser(user);
        } else {
            String hashedPassword = (rawPassword != null && !rawPassword.trim().isEmpty())
                    ? PasswordUtil.hashPassword(rawPassword.trim())
                    : PasswordUtil.hashPassword("123456");
            user.setPassWord(hashedPassword);
            userDAO.insertUser(user);
        }

        resp.sendRedirect("admin-user");
    }
}
