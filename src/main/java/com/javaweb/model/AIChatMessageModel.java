package com.javaweb.model;

import java.sql.Timestamp;

public class AIChatMessageModel {
    private int chatId;
    private int userId;
    private String sessionId;
    private String messageRole;
    private String messageContent;
    private String recommendedProducts;
    private Timestamp createdAt;

    public AIChatMessageModel() {
    }

    public AIChatMessageModel(int chatId, int userId, String sessionId, String messageRole,
                             String messageContent, String recommendedProducts, Timestamp createdAt) {
        this.chatId = chatId;
        this.userId = userId;
        this.sessionId = sessionId;
        this.messageRole = messageRole;
        this.messageContent = messageContent;
        this.recommendedProducts = recommendedProducts;
        this.createdAt = createdAt;
    }

    public AIChatMessageModel(int userId, String sessionId, String messageRole,
                             String messageContent, String recommendedProducts) {
        this.userId = userId;
        this.sessionId = sessionId;
        this.messageRole = messageRole;
        this.messageContent = messageContent;
        this.recommendedProducts = recommendedProducts;
    }

    public int getChatId() {
        return chatId;
    }

    public void setChatId(int chatId) {
        this.chatId = chatId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getSessionId() {
        return sessionId;
    }

    public void setSessionId(String sessionId) {
        this.sessionId = sessionId;
    }

    public String getMessageRole() {
        return messageRole;
    }

    public void setMessageRole(String messageRole) {
        this.messageRole = messageRole;
    }

    public String getMessageContent() {
        return messageContent;
    }

    public void setMessageContent(String messageContent) {
        this.messageContent = messageContent;
    }

    public String getRecommendedProducts() {
        return recommendedProducts;
    }

    public void setRecommendedProducts(String recommendedProducts) {
        this.recommendedProducts = recommendedProducts;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
