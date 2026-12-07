package com.javaweb.dao;

import com.javaweb.model.RecommendationLogModel;

public interface IRecommendationLogDAO {
    void insert(RecommendationLogModel log);
    void updateClickedProduct(int logId, int productId);
}
