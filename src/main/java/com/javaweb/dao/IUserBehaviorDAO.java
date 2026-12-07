package com.javaweb.dao;

import java.util.List;
import java.util.Map;

import com.javaweb.model.UserBehaviorModel;

public interface IUserBehaviorDAO {
    void insert(UserBehaviorModel behavior);
    List<UserBehaviorModel> findByUserId(int userId);
    List<UserBehaviorModel> findByProductId(int productId);
    List<Integer> findMostViewedProductIds(int limit);
    List<Integer> findProductIdsByUserBehavior(int userId, String behaviorType);
    Map<Integer, Integer> getUserProductInteractionMatrix();
}
