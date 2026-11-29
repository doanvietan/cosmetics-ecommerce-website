package com.javaweb.dto;

import java.util.ArrayList;
import java.util.List;

import com.javaweb.model.ProductModel;

public class RecommendationDTO {
    private List<ProductModel> products;
    private String recommendationType;
    private int totalCount;

    public RecommendationDTO() {
        this.products = new ArrayList<>();
    }

    public RecommendationDTO(List<ProductModel> products, String recommendationType, int totalCount) {
        this.products = products;
        this.recommendationType = recommendationType;
        this.totalCount = totalCount;
    }

    public List<ProductModel> getProducts() {
        return products;
    }

    public void setProducts(List<ProductModel> products) {
        this.products = products;
    }

    public String getRecommendationType() {
        return recommendationType;
    }

    public void setRecommendationType(String recommendationType) {
        this.recommendationType = recommendationType;
    }

    public int getTotalCount() {
        return totalCount;
    }

    public void setTotalCount(int totalCount) {
        this.totalCount = totalCount;
    }
}
