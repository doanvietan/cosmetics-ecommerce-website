package com.javaweb.dao;

import java.util.List;

import com.javaweb.model.ProductAttributeModel;

public interface IProductAttributeDAO {
    ProductAttributeModel findByProductId(int productId);
    List<ProductAttributeModel> findAll();
    void insert(ProductAttributeModel attr);
    void update(ProductAttributeModel attr);
    List<ProductAttributeModel> findBySkinType(String skinType);
}
