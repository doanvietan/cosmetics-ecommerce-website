package com.javaweb.dao;

import java.util.List;

import com.javaweb.model.AIChatMessageModel;

public interface IAIChatHistoryDAO {
    void insert(AIChatMessageModel message);
    List<AIChatMessageModel> findBySessionId(String sessionId);
    List<AIChatMessageModel> findRecentByUserId(int userId, int limit);
}
