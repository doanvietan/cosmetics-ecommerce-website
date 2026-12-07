package com.javaweb.controller.web;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.javaweb.dao.ICartDAO;
import com.javaweb.dao.IProductDAO;
import com.javaweb.model.CartModel;
import com.javaweb.service.recommendation.RecommendationService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class HomeController {

    @Autowired
    private ICartDAO cartDAO;

    @Autowired
    private IProductDAO productDAO;

    @Autowired
    private RecommendationService recommendationService;

    @GetMapping({"/", "/home", "/dang-nhap"})
    public String home(@RequestParam(value = "action", required = false) String action,
                       HttpServletRequest request,
                       HttpSession session,
                       Model model) {
        if ("logout".equals(action)) {
            if (session != null) {
                session.invalidate();
            }
            return "redirect:/home";
        }

        model.addAttribute("Product", productDAO.productFindAll());

        int userId = (session != null && session.getAttribute("userId") instanceof Integer)
                ? (Integer) session.getAttribute("userId") : 0;
        try {
            model.addAttribute("aiRecommendations", recommendationService.getHomeRecommendations(userId));
        } catch (Exception e) {
            e.printStackTrace();
        }

        return "web/home";
    }

    @PostMapping({"/home", "/dang-nhap"})
    public String addToCart(@RequestParam("productId") int productId, HttpSession session) {
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        if (userId != null) {
            CartModel cartModel = new CartModel(productId, userId, 1);
            cartDAO.cartInsert(cartModel);
            return "redirect:/cart";
        } else {
            return "redirect:/login";
        }
    }
}
