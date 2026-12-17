package com.javaweb.controller.web;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Locale;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.google.gson.JsonObject;
import com.javaweb.dao.ICartDAO;
import com.javaweb.dao.IProductDAO;
import com.javaweb.dao.IReviewDAO;
import com.javaweb.dao.IWishlistDAO;
import com.javaweb.model.CartModel;
import com.javaweb.model.ProductModel;
import com.javaweb.model.ReviewModel;
import com.javaweb.service.ai.RagRetrievalService;
import com.javaweb.service.recommendation.RecommendationService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class SingleProductController {

    @Autowired
    private IProductDAO productDAO;

    @Autowired
    private ICartDAO cartDAO;

    @Autowired
    private IReviewDAO reviewDAO;

    @Autowired
    private IWishlistDAO wishlistDAO;

    @Autowired
    private RecommendationService recommendationService;

    @Autowired
    private RagRetrievalService ragRetrievalService;

    @GetMapping({"/single-product", "/singleproduct"})
    public String showProduct(@RequestParam("productId") int productId,
                              HttpSession session,
                              Model model) {
        ProductModel product = productDAO.productFindById(productId);
        List<ReviewModel> reviews = reviewDAO.findByProductId(productId);

        double averageRating = 0.0;
        int roundedRating = 0;

        if (reviews != null && !reviews.isEmpty()) {
            int sum = 0;
            for (ReviewModel review : reviews) {
                sum += review.getRating();
            }
            averageRating = (double) sum / reviews.size();
            roundedRating = (int) Math.round(averageRating);
        }

        boolean isWishlisted = false;
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        if (userId != null) {
            isWishlisted = wishlistDAO.exists(userId, productId);
        }

        model.addAttribute("averageRating", averageRating);
        model.addAttribute("averageRatingFormatted", String.format(Locale.US, "%.1f", averageRating));
        model.addAttribute("roundedRating", roundedRating);
        model.addAttribute("reviewCount", reviews != null ? reviews.size() : 0);
        model.addAttribute("isWishlisted", isWishlisted);
        model.addAttribute("productId", productId);
        model.addAttribute("product", product);
        model.addAttribute("reviews", reviews);

        try {
            model.addAttribute("similarProducts", recommendationService.getSimilarProducts(productId).getProducts());
        } catch (Exception e) {
            e.printStackTrace();
        }

        return "web/singleproduct";
    }

    @PostMapping({"/single-product", "/singleproduct"})
    @ResponseBody
    public ResponseEntity<String> handlePost(@RequestParam("productId") int productId,
                                             @RequestParam("actionType") String actionType,
                                             @RequestParam(value = "quantity", defaultValue = "1") int quantity,
                                             @RequestParam(value = "rating", defaultValue = "5") int rating,
                                             @RequestParam(value = "comment", required = false) String comment,
                                             @RequestParam(value = "ajax", required = false) String ajaxParam,
                                             HttpServletRequest req,
                                             HttpSession session) {
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        boolean isAjax = "XMLHttpRequest".equalsIgnoreCase(req.getHeader("X-Requested-With"))
                || "true".equalsIgnoreCase(ajaxParam);

        if (userId == null) {
            if (isAjax) {
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                        .header("Content-Type", "application/json;charset=UTF-8")
                        .body("{\"success\":false,\"message\":\"Vui lòng đăng nhập để thực hiện chức năng này!\"}");
            }
            return ResponseEntity.status(HttpStatus.FOUND)
                    .header("Location", req.getContextPath() + "/login")
                    .build();
        }

        if ("addReview".equals(actionType)) {
            ReviewModel review = new ReviewModel();
            review.setProductId(productId);
            review.setUserId(userId);
            review.setRating(rating);
            review.setComment(comment != null ? comment : "");
            reviewDAO.insertReview(review);
            ragRetrievalService.invalidateIndex();

            if (isAjax) {
                String userName = (String) session.getAttribute("userName");
                if (userName == null || userName.trim().isEmpty()) {
                    userName = "Khách hàng";
                }

                List<ReviewModel> reviews = reviewDAO.findByProductId(productId);
                int count = reviews != null ? reviews.size() : 1;
                double sum = 0;
                if (reviews != null) {
                    for (ReviewModel r : reviews) {
                        sum += r.getRating();
                    }
                }
                double avg = count > 0 ? sum / count : rating;
                int rounded = (int) Math.round(avg);

                SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
                String reviewDateStr = sdf.format(new Date());

                JsonObject resObj = new JsonObject();
                resObj.addProperty("success", true);
                resObj.addProperty("userName", userName);
                resObj.addProperty("rating", rating);
                resObj.addProperty("comment", comment != null ? comment : "");
                resObj.addProperty("reviewDate", reviewDateStr);
                resObj.addProperty("reviewCount", count);
                resObj.addProperty("averageRating", String.format(Locale.US, "%.1f", avg));
                resObj.addProperty("averageRatingValue", avg);
                resObj.addProperty("roundedRating", rounded);

                return ResponseEntity.ok()
                        .header("Content-Type", "application/json;charset=UTF-8")
                        .body(resObj.toString());
            }

            return ResponseEntity.status(HttpStatus.FOUND)
                    .header("Location", req.getContextPath() + "/single-product?productId=" + productId)
                    .build();

        } else if ("addToCart".equals(actionType)) {
            CartModel cartModel = new CartModel(productId, userId, quantity);
            cartDAO.cartInsert(cartModel);

            if (isAjax) {
                int totalItems = cartDAO.getCartTotalQuantity(userId);
                JsonObject res = new JsonObject();
                res.addProperty("success", true);
                res.addProperty("message", "Đã thêm sản phẩm vào giỏ hàng thành công!");
                res.addProperty("productId", productId);
                res.addProperty("quantity", quantity);
                res.addProperty("totalItems", totalItems);
                return ResponseEntity.ok()
                        .header("Content-Type", "application/json;charset=UTF-8")
                        .body(res.toString());
            }

            return ResponseEntity.status(HttpStatus.FOUND)
                    .header("Location", req.getContextPath() + "/cart")
                    .build();
        }

        return ResponseEntity.ok("{}");
    }
}
