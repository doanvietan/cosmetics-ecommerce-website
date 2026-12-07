package com.javaweb.dao;

import java.util.List;

import com.javaweb.model.UserModel;

public interface IUserDAO {
	UserModel findByUsernameAndPassword(String userName, String passWord);
	UserModel findByUsername(String userName);
	UserModel findByEmail(String email);
	UserModel findByPhone(String phone);
	UserModel findByUsernameOrEmail(String identifier);
	UserModel findById(int userId);
	List<UserModel> findAllUser();
	void updateUser(UserModel user);
	void updatePassword(int userId, String hashedPassword);
	boolean deleteUser(int userId);
	void insertUser(UserModel user);
}
