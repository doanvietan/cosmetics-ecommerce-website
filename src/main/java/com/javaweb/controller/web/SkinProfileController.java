package com.javaweb.controller.web;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.javaweb.dao.ISkinProfileDAO;
import com.javaweb.model.SkinProfileModel;

import jakarta.servlet.http.HttpSession;

@Controller
public class SkinProfileController {

    @Autowired
    private ISkinProfileDAO skinProfileDAO;

    @GetMapping("/skin-profile")
    public String showProfile(HttpSession session, Model model) {
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        if (userId == null) {
            return "redirect:/login";
        }
        SkinProfileModel profile = skinProfileDAO.findByUserId(userId);
        model.addAttribute("profile", profile);
        return "web/skin-profile";
    }

    @PostMapping("/skin-profile")
    public String saveProfile(@RequestParam(value = "skinType", required = false) String skinType,
                              @RequestParam(value = "skinConcerns", required = false) String[] skinConcernsArr,
                              @RequestParam(value = "ageRange", required = false) String ageRange,
                              @RequestParam(value = "budgetRange", required = false) String budgetRange,
                              @RequestParam(value = "allergies", required = false) String allergies,
                              @RequestParam(value = "preferences", required = false) String preferences,
                              @RequestParam(value = "redirect", required = false) String redirect,
                              HttpSession session) {
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        if (userId == null) {
            return "redirect:/login";
        }

        String skinConcerns = "";
        if (skinConcernsArr != null && skinConcernsArr.length > 0) {
            skinConcerns = String.join(",", skinConcernsArr);
        }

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

        if ("home".equalsIgnoreCase(redirect)) {
            return "redirect:/home?profileSuccess=true";
        } else {
            return "redirect:/skin-profile?saved=true";
        }
    }
}
