package com.javaweb.model;

import java.sql.Timestamp;

public class RecommendationLogModel {
    private int logId;
    private int userId;
    private String recommendationType;
    private String recommendedProductIds;
    private String context;
    private int clickedProductId;
    private Timestamp createdAt;

    public RecommendationLogModel() {
    }

    public RecommendationLogModel(int logId, int userId, String recommendationType,
                                  String recommendedProductIds, String context,
                                  int clickedProductId, Timestamp createdAt) {
        this.logId = logId;
        this.userId = userId;
        this.recommendationType = recommendationType;
        this.recommendedProductIds = recommendedProductIds;
        this.context = context;
        this.clickedProductId = clickedProductId;
        this.createdAt = createdAt;
    }

    public RecommendationLogModel(int userId, String recommendationType,
                                  String recommendedProductIds, String context) {
        this.userId = userId;
        this.recommendationType = recommendationType;
        this.recommendedProductIds = recommendedProductIds;
        this.context = context;
    }

    public int getLogId() {
        return logId;
    }

    public void setLogId(int logId) {
        this.logId = logId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getRecommendationType() {
        return recommendationType;
    }

    public void setRecommendationType(String recommendationType) {
        this.recommendationType = recommendationType;
    }

    public String getRecommendedProductIds() {
        return recommendedProductIds;
    }

    public void setRecommendedProductIds(String recommendedProductIds) {
        this.recommendedProductIds = recommendedProductIds;
    }

    public String getContext() {
        return context;
    }

    public void setContext(String context) {
        this.context = context;
    }

    public int getClickedProductId() {
        return clickedProductId;
    }

    public void setClickedProductId(int clickedProductId) {
        this.clickedProductId = clickedProductId;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
