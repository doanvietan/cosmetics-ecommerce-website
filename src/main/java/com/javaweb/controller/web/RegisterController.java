package com.javaweb.controller.web;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.javaweb.dao.IUserDAO;
import com.javaweb.model.UserModel;
import com.javaweb.util.PasswordUtil;

@Controller
public class RegisterController {

    @Autowired
    private IUserDAO userDAO;

    @GetMapping("/register")
    public String showRegister() {
        return "web/login";
    }

    @PostMapping("/register")
    public String processRegister(@RequestParam("username") String username,
                                  @RequestParam("email") String email,
                                  @RequestParam("password") String password,
                                  @RequestParam(value = "confirmPassword", required = false) String confirmPassword,
                                  @RequestParam(value = "phone", required = false) String phone,
                                  @RequestParam(value = "phoneNumber", required = false) String phoneNumber,
                                  @RequestParam(value = "address", required = false) String address,
                                  Model model) {
        if (phone == null || phone.trim().isEmpty()) {
            phone = phoneNumber;
        }

        model.addAttribute("regUsername", username);
        model.addAttribute("regEmail", email);
        model.addAttribute("regPhone", phone);
        model.addAttribute("regAddress", address);

        if (username == null || username.trim().isEmpty()) {
            model.addAttribute("registerError", "Vui lòng nhập tên đăng nhập!");
            return "web/login";
        }

        if (email == null || email.trim().isEmpty()) {
            model.addAttribute("registerError", "Vui lòng nhập địa chỉ email!");
            return "web/login";
        }

        if (password == null || password.trim().isEmpty()) {
            model.addAttribute("registerError", "Vui lòng nhập mật khẩu!");
            return "web/login";
        }

        if (confirmPassword != null && !password.equals(confirmPassword)) {
            model.addAttribute("registerError", "Mật khẩu xác nhận không trùng khớp!");
            return "web/login";
        }

        UserModel existingUser = userDAO.findByUsername(username.trim());
        if (existingUser != null) {
            model.addAttribute("registerError", "Tên đăng nhập đã tồn tại, vui lòng chọn tên khác!");
            return "web/login";
        }

        UserModel existingEmailUser = userDAO.findByUsernameOrEmail(email.trim());
        if (existingEmailUser != null) {
            model.addAttribute("registerError", "Email này đã được sử dụng!");
            return "web/login";
        }

        String hashedPassword = PasswordUtil.hashPassword(password);

        UserModel user = new UserModel();
        user.setUserName(username.trim());
        user.setEmail(email.trim());
        user.setPassWord(hashedPassword);
        user.setPhoneNumber(phone != null ? phone.trim() : "");
        user.setAddress(address != null ? address.trim() : "");
        user.setRole("user");

        userDAO.insertUser(user);

        return "redirect:/login?message=register_success";
    }
}
