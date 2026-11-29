package com.javaweb.model;

import java.sql.Timestamp;

public class UserBehaviorModel {
    private int behaviorId;
    private int userId;
    private int productId;
    private String behaviorType;
    private String behaviorValue;
    private Timestamp createdAt;

    public UserBehaviorModel() {
    }

    public UserBehaviorModel(int behaviorId, int userId, int productId, String behaviorType,
                             String behaviorValue, Timestamp createdAt) {
        this.behaviorId = behaviorId;
        this.userId = userId;
        this.productId = productId;
        this.behaviorType = behaviorType;
        this.behaviorValue = behaviorValue;
        this.createdAt = createdAt;
    }

    public UserBehaviorModel(int userId, int productId, String behaviorType, String behaviorValue) {
        this.userId = userId;
        this.productId = productId;
        this.behaviorType = behaviorType;
        this.behaviorValue = behaviorValue;
    }

    public int getBehaviorId() {
        return behaviorId;
    }

    public void setBehaviorId(int behaviorId) {
        this.behaviorId = behaviorId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public int getProductId() {
        return productId;
    }

    public void setProductId(int productId) {
        this.productId = productId;
    }

    public String getBehaviorType() {
        return behaviorType;
    }

    public void setBehaviorType(String behaviorType) {
        this.behaviorType = behaviorType;
    }

    public String getBehaviorValue() {
        return behaviorValue;
    }

    public void setBehaviorValue(String behaviorValue) {
        this.behaviorValue = behaviorValue;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
