package com.javaweb.controller.web;

import java.io.IOException;

import javax.inject.Inject;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.javaweb.dao.ISkinProfileDAO;
import com.javaweb.model.SkinProfileModel;

/**
 * Controller quản lý hồ sơ da cá nhân của khách hàng
 */
@WebServlet(urlPatterns = { "/skin-profile" })
public class SkinProfileController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Inject
    private ISkinProfileDAO skinProfileDAO;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;

        if (userId == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Tải thông tin hồ sơ da hiện tại của người dùng
        SkinProfileModel profile = skinProfileDAO.findByUserId(userId);
        req.setAttribute("profile", profile);

        req.getRequestDispatcher("/views/web/skin-profile.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        HttpSession session = req.getSession(false);
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;

        if (userId == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Lấy dữ liệu từ biểu mẫu
        String skinType = req.getParameter("skinType");
        String[] skinConcernsArr = req.getParameterValues("skinConcerns");
        String skinConcerns;
        if (skinConcernsArr != null && skinConcernsArr.length > 0) {
            skinConcerns = String.join(",", skinConcernsArr);
        } else {
            skinConcerns = req.getParameter("skinConcerns");
        }

        String ageRange = req.getParameter("ageRange");
        String budgetRange = req.getParameter("budgetRange");
        String allergies = req.getParameter("allergies");
        String preferences = req.getParameter("preferences");

        // Kiểm tra xem người dùng đã có hồ sơ chưa để cập nhật hoặc tạo mới
        SkinProfileModel existingProfile = skinProfileDAO.findByUserId(userId);

        if (existingProfile != null) {
            existingProfile.setSkinType(skinType);
            existingProfile.setSkinConcerns(skinConcerns);
            existingProfile.setAgeRange(ageRange);
            existingProfile.setBudgetRange(budgetRange);
            existingProfile.setAllergies(allergies);
            existingProfile.setPreferences(preferences);
            skinProfileDAO.update(existingProfile);
        } else {
            SkinProfileModel newProfile = new SkinProfileModel(
                    userId,
                    skinType,
                    skinConcerns,
                    ageRange,
                    budgetRange,
                    allergies,
                    preferences
            );
            skinProfileDAO.insert(newProfile);
        }

        String redirect = req.getParameter("redirect");
        if ("home".equalsIgnoreCase(redirect)) {
            resp.sendRedirect(req.getContextPath() + "/home?profileSuccess=true");
        } else {
            resp.sendRedirect(req.getContextPath() + "/skin-profile?saved=true");
        }
    }
}
