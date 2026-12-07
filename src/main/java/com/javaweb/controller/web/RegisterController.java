package com.javaweb.controller.web;

import java.util.regex.Pattern;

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

    private static final Pattern USERNAME_PATTERN = Pattern.compile("^[a-zA-Z0-9._-]{3,30}$");
    private static final Pattern EMAIL_PATTERN = Pattern.compile("^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$");
    private static final Pattern VN_PHONE_PATTERN = Pattern.compile("^(0|\\+84)[35789][0-9]{8}$");

    @Autowired
    private IUserDAO userDAO;

    @GetMapping("/register")
    public String showRegister() {
        return "web/login";
    }

    @PostMapping("/register")
    public String processRegister(@RequestParam(value = "username", required = false) String username,
                                  @RequestParam(value = "email", required = false) String email,
                                  @RequestParam(value = "password", required = false) String password,
                                  @RequestParam(value = "confirmPassword", required = false) String confirmPassword,
                                  @RequestParam(value = "phone", required = false) String phone,
                                  @RequestParam(value = "phoneNumber", required = false) String phoneNumber,
                                  @RequestParam(value = "address", required = false) String address,
                                  Model model) {
        if (phone == null || phone.trim().isEmpty()) {
            phone = phoneNumber;
        }

        String cleanUsername = username != null ? username.trim() : "";
        String cleanEmail = email != null ? email.trim().toLowerCase() : "";
        String cleanPhone = phone != null ? phone.replaceAll("[\\s.-]", "").trim() : "";
        String cleanAddress = address != null ? address.trim() : "";

        // Giữ lại thông tin đã nhập khi trả về lỗi
        model.addAttribute("regUsername", cleanUsername);
        model.addAttribute("regEmail", cleanEmail);
        model.addAttribute("regPhone", cleanPhone);
        model.addAttribute("regAddress", cleanAddress);

        // 1. Validate Tên đăng nhập
        if (cleanUsername.isEmpty()) {
            model.addAttribute("registerError", "Vui lòng nhập tên tài khoản!");
            return "web/login";
        }
        if (!USERNAME_PATTERN.matcher(cleanUsername).matches()) {
            model.addAttribute("registerError", "Tên tài khoản phải dài 3-30 ký tự và chỉ gồm chữ cái, số, dấu chấm, gạch ngang hoặc gạch dưới (không khoảng trắng).");
            return "web/login";
        }

        // 2. Validate Email
        if (cleanEmail.isEmpty()) {
            model.addAttribute("registerError", "Vui lòng nhập địa chỉ email!");
            return "web/login";
        }
        if (!EMAIL_PATTERN.matcher(cleanEmail).matches()) {
            model.addAttribute("registerError", "Địa chỉ email không đúng định dạng (ví dụ: ten@domain.com).");
            return "web/login";
        }

        // 3. Validate Mật khẩu & Xác nhận mật khẩu
        if (password == null || password.isEmpty()) {
            model.addAttribute("registerError", "Vui lòng nhập mật khẩu!");
            return "web/login";
        }
        if (password.length() < 6 || password.length() > 64) {
            model.addAttribute("registerError", "Mật khẩu phải có độ dài từ 6 đến 64 ký tự!");
            return "web/login";
        }
        if (password.trim().isEmpty()) {
            model.addAttribute("registerError", "Mật khẩu không được chỉ chứa khoảng trắng!");
            return "web/login";
        }
        if (confirmPassword == null || confirmPassword.isEmpty()) {
            model.addAttribute("registerError", "Vui lòng nhập lại mật khẩu để xác nhận!");
            return "web/login";
        }
        if (!password.equals(confirmPassword)) {
            model.addAttribute("registerError", "Mật khẩu xác nhận không trùng khớp!");
            return "web/login";
        }

        // 4. Validate Số điện thoại (nếu có nhập)
        if (!cleanPhone.isEmpty()) {
            if (!VN_PHONE_PATTERN.matcher(cleanPhone).matches()) {
                model.addAttribute("registerError", "Số điện thoại không hợp lệ (cần 10 chữ số, bắt đầu bằng 03/05/07/08/09 hoặc +84).");
                return "web/login";
            }
            if (userDAO.findByPhone(cleanPhone) != null) {
                model.addAttribute("registerError", "Số điện thoại này đã được đăng ký cho tài khoản khác!");
                return "web/login";
            }
        }

        // 5. Kiểm tra trùng tên tài khoản & email
        if (userDAO.findByUsername(cleanUsername) != null) {
            model.addAttribute("registerError", "Tên tài khoản đã tồn tại, vui lòng chọn tên khác!");
            return "web/login";
        }
        if (userDAO.findByEmail(cleanEmail) != null) {
            model.addAttribute("registerError", "Địa chỉ email này đã được sử dụng!");
            return "web/login";
        }

        // 6. Mã hóa mật khẩu bằng BCrypt trước khi lưu vào cơ sở dữ liệu
        String hashedPassword = PasswordUtil.hashPassword(password);

        UserModel user = new UserModel();
        user.setUserName(cleanUsername);
        user.setEmail(cleanEmail);
        user.setPassWord(hashedPassword);
        user.setPhoneNumber(cleanPhone);
        user.setAddress(cleanAddress);
        user.setRole("user");

        userDAO.insertUser(user);

        return "redirect:/login?message=register_success";
    }
}
