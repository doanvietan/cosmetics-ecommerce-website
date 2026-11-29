package com.javaweb.dto;

import java.util.ArrayList;
import java.util.List;

import com.javaweb.model.ProductModel;

public class ChatResponseDTO {
    private String message;
    private List<Integer> recommendedProductIds;
    private String followUpQuestion;
    private List<ProductModel> products;

    public ChatResponseDTO() {
        this.recommendedProductIds = new ArrayList<>();
        this.products = new ArrayList<>();
    }

    public ChatResponseDTO(String message, List<Integer> recommendedProductIds,
                           String followUpQuestion, List<ProductModel> products) {
        this.message = message;
        this.recommendedProductIds = recommendedProductIds;
        this.followUpQuestion = followUpQuestion;
        this.products = products;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public List<Integer> getRecommendedProductIds() {
        return recommendedProductIds;
    }

    public void setRecommendedProductIds(List<Integer> recommendedProductIds) {
        this.recommendedProductIds = recommendedProductIds;
    }

    public String getFollowUpQuestion() {
        return followUpQuestion;
    }

    public void setFollowUpQuestion(String followUpQuestion) {
        this.followUpQuestion = followUpQuestion;
    }

    public List<ProductModel> getProducts() {
        return products;
    }

    public void setProducts(List<ProductModel> products) {
        this.products = products;
    }
}
