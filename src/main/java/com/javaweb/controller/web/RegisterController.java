package com.javaweb.controller.web;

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

@WebServlet("/register")
public class RegisterController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Inject
    private IUserDAO userDAO;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/views/web/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String username = req.getParameter("username");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");
        String phone = req.getParameter("phone");
        if (phone == null || phone.trim().isEmpty()) {
            phone = req.getParameter("phoneNumber");
        }
        String address = req.getParameter("address");

        // Giữ lại giá trị người dùng đã nhập để hiển thị lại nếu có lỗi
        req.setAttribute("regUsername", username);
        req.setAttribute("regEmail", email);
        req.setAttribute("regPhone", phone);
        req.setAttribute("regAddress", address);

        if (username == null || username.trim().isEmpty()) {
            req.setAttribute("registerError", "Vui lòng nhập tên đăng nhập!");
            req.getRequestDispatcher("/views/web/login.jsp").forward(req, resp);
            return;
        }

        if (email == null || email.trim().isEmpty()) {
            req.setAttribute("registerError", "Vui lòng nhập địa chỉ email!");
            req.getRequestDispatcher("/views/web/login.jsp").forward(req, resp);
            return;
        }

        if (password == null || password.trim().isEmpty()) {
            req.setAttribute("registerError", "Vui lòng nhập mật khẩu!");
            req.getRequestDispatcher("/views/web/login.jsp").forward(req, resp);
            return;
        }

        if (confirmPassword != null && !password.equals(confirmPassword)) {
            req.setAttribute("registerError", "Mật khẩu xác nhận không trùng khớp!");
            req.getRequestDispatcher("/views/web/login.jsp").forward(req, resp);
            return;
        }

        // Kiểm tra xem tên đăng nhập hoặc email đã tồn tại chưa
        UserModel existingUser = userDAO.findByUsername(username.trim());
        if (existingUser != null) {
            req.setAttribute("registerError", "Tên đăng nhập đã tồn tại, vui lòng chọn tên khác!");
            req.getRequestDispatcher("/views/web/login.jsp").forward(req, resp);
            return;
        }

        UserModel existingEmailUser = userDAO.findByUsernameOrEmail(email.trim());
        if (existingEmailUser != null) {
            req.setAttribute("registerError", "Email này đã được sử dụng!");
            req.getRequestDispatcher("/views/web/login.jsp").forward(req, resp);
            return;
        }

        // Băm mật khẩu bằng PasswordUtil (SHA-256)
        String hashedPassword = PasswordUtil.hashPassword(password);

        // Khởi tạo UserModel mới với role "user"
        UserModel user = new UserModel();
        user.setUserName(username.trim());
        user.setEmail(email.trim());
        user.setPassWord(hashedPassword);
        user.setPhoneNumber(phone != null ? phone.trim() : "");
        user.setAddress(address != null ? address.trim() : "");
        user.setRole("user");

        userDAO.insertUser(user);

        // Chuyển hướng đến trang đăng nhập với thông báo thành công
        resp.sendRedirect(req.getContextPath() + "/login?message=register_success");
    }
}
