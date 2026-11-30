package com.javaweb.controller.api;

import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.javaweb.dto.RecommendationDTO;
import com.javaweb.service.recommendation.RecommendationService;

import jakarta.servlet.http.HttpSession;

@RestController
@RequestMapping("/api/recommendations")
public class AIRecommendationController {

    @Autowired
    private RecommendationService recommendationService;

    @GetMapping
    public ResponseEntity<?> getRecommendations(@RequestParam(value = "type", required = false) String type,
                                                @RequestParam(value = "productId", required = false) Integer productId,
                                                HttpSession session) {
        if ("similar".equalsIgnoreCase(type)) {
            if (productId == null) {
                return ResponseEntity.badRequest()
                        .body(Map.of("error", "Bad Request", "message", "Thiếu tham số productId cho gợi ý sản phẩm tương tự."));
            }
            RecommendationDTO dto = recommendationService.getSimilarProducts(productId);
            return ResponseEntity.ok(dto);
        } else {
            int userId = 0;
            if (session != null && session.getAttribute("userId") instanceof Integer) {
                userId = (Integer) session.getAttribute("userId");
            }
            RecommendationDTO dto = recommendationService.getHomeRecommendations(userId);
            return ResponseEntity.ok(dto);
        }
    }

    @PostMapping
    public ResponseEntity<?> logClick(@RequestParam(value = "action", required = false) String action,
                                      @RequestParam(value = "logId", required = false) Integer logId,
                                      @RequestParam(value = "productId", required = false) Integer productId,
                                      HttpSession session) {
        if ("click".equalsIgnoreCase(action) && logId != null && productId != null) {
            int userId = 0;
            if (session != null && session.getAttribute("userId") instanceof Integer) {
                userId = (Integer) session.getAttribute("userId");
            }
            recommendationService.logClick(userId, logId, productId);
            return ResponseEntity.ok(Map.of("success", true, "message", "Đã ghi nhận tương tác click."));
        }
        return ResponseEntity.badRequest().body(Map.of("error", "Unsupported action or invalid parameters"));
    }
}
