package com.javaweb.dao;

import java.util.List;

import com.javaweb.model.CategoryModel;

public interface ICategoryDAO {
	List<CategoryModel> findAllCategory();
	CategoryModel findById(int categoryId);
	boolean insertCategory(CategoryModel category);
	boolean updateCategory(CategoryModel category);
	boolean deleteCategory(int categoryId);
}
