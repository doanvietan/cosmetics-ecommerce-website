package com.javaweb.controller.admin;

import java.util.List;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.javaweb.dao.IUserDAO;
import com.javaweb.model.UserModel;

@Controller("adminUserController")
public class UserController {

    @Autowired
    private IUserDAO userDAO;

    @GetMapping({"/admin-user", "/admin/users"})
    public String listUsers(@RequestParam(value = "userId", required = false) Integer userId,
                            @RequestParam(value = "action", required = false) String action,
                            @RequestParam(value = "keyword", required = false) String keyword,
                            Model model) {
        if ("delete".equalsIgnoreCase(action) && userId != null) {
            try {
                userDAO.deleteUser(userId);
                return "redirect:/admin-user";
            } catch (Exception e) {
                model.addAttribute("error", "ID người dùng không hợp lệ.");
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
            model.addAttribute("keyword", keyword.trim());
        }

        model.addAttribute("UserList", users);
        return "admin/user";
    }
}
