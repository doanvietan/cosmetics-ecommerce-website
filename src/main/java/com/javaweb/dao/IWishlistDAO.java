package com.javaweb.dao;

import java.util.List;

import com.javaweb.model.ProductModel;

public interface IWishlistDAO {
    void insert(int userId, int productId);
    void delete(int userId, int productId);
    List<ProductModel> findByUserId(int userId);
    boolean exists(int userId, int productId);
}
