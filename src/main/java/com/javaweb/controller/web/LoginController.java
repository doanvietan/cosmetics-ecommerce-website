package com.javaweb.controller.web;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.javaweb.dao.IUserDAO;
import com.javaweb.model.UserModel;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class LoginController {

    @Autowired
    private IUserDAO userDAO;

    @GetMapping("/login")
    public String showLogin(@RequestParam(value = "action", required = false) String action,
                            HttpSession session,
                            Model model) {
        if ("logout".equalsIgnoreCase(action)) {
            if (session != null) {
                session.invalidate();
            }
            return "redirect:/login";
        }
        return "web/login";
    }

    @PostMapping("/login")
    public String processLogin(@RequestParam("username") String userName,
                               @RequestParam("password") String passWord,
                               HttpServletRequest req,
                               HttpSession session,
                               Model model) {
        UserModel user = userDAO.findByUsernameAndPassword(userName, passWord);

        if (user != null) {
            session.setAttribute("userId", user.getUserId());
            session.setAttribute("userRole", user.getRole());
            session.setAttribute("userName", user.getUserName());

            if ("admin".equalsIgnoreCase(user.getRole())) {
                return "redirect:/admin-dashboard";
            } else {
                return "redirect:/home";
            }
        } else {
            model.addAttribute("errorMessage", "Tên đăng nhập hoặc mật khẩu không đúng!");
            return "web/login";
        }
    }
}
