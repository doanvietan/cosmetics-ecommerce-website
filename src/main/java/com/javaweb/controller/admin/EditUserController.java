package com.javaweb.controller.admin;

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
public class EditUserController {

    @Autowired
    private IUserDAO userDAO;

    @GetMapping({"/admin-edit-user", "/admin-edituser"})
    public String showEditUser(@RequestParam(value = "userId", required = false) Integer userId,
                               @RequestParam(value = "userIdd", required = false) Integer userIdd,
                               @RequestParam(value = "action", required = false) String action,
                               Model model) {
        if (userId == null) {
            userId = userIdd;
        }

        if ("delete".equalsIgnoreCase(action) && userId != null) {
            try {
                userDAO.deleteUser(userId);
                return "redirect:/admin-user";
            } catch (Exception e) {
                model.addAttribute("error", "ID người dùng không hợp lệ.");
            }
        } else if ("edit".equalsIgnoreCase(action) && userId != null) {
            UserModel user = userDAO.findById(userId);
            model.addAttribute("user", user);
            model.addAttribute("userId", userId);
        }

        return "admin/edituser";
    }

    @PostMapping({"/admin-edit-user", "/admin-edituser"})
    public String saveUser(@RequestParam(value = "userId", required = false) Integer userId,
                           @RequestParam(value = "userIdd", required = false) Integer userIdd,
                           @RequestParam("userName") String userName,
                           @RequestParam("email") String email,
                           @RequestParam(value = "passWord", required = false) String rawPassword,
                           @RequestParam(value = "phoneNumber", required = false) String phoneNumber,
                           @RequestParam(value = "address", required = false) String address,
                           @RequestParam(value = "role", defaultValue = "user") String role) {
        if (userId == null) {
            userId = userIdd;
        }

        UserModel user = new UserModel();
        user.setUserName(userName);
        user.setEmail(email);
        user.setPhoneNumber(phoneNumber);
        user.setAddress(address);
        user.setRole(role != null ? role : "user");

        if (userId != null && userId > 0) {
            user.setUserId(userId);
            UserModel existingUser = userDAO.findById(userId);
            if (rawPassword != null && !rawPassword.trim().isEmpty()) {
                user.setPassWord(PasswordUtil.hashPassword(rawPassword.trim()));
            } else if (existingUser != null) {
                user.setPassWord(existingUser.getPassWord());
            }
            userDAO.updateUser(user);
        } else {
            String hashedPassword = (rawPassword != null && !rawPassword.trim().isEmpty())
                    ? PasswordUtil.hashPassword(rawPassword.trim())
                    : PasswordUtil.hashPassword("123456");
            user.setPassWord(hashedPassword);
            userDAO.insertUser(user);
        }

        return "redirect:/admin-user";
    }
}
