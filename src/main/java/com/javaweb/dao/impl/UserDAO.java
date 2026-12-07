package com.javaweb.dao.impl;

import org.springframework.stereotype.Repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.javaweb.dao.IUserDAO;
import com.javaweb.model.UserModel;
import com.javaweb.util.PasswordUtil;

@Repository
public class UserDAO implements IUserDAO {

	private UserModel mapRow(ResultSet rs) throws SQLException {
		UserModel user = new UserModel();
		user.setUserId(rs.getInt("user_id"));
		user.setUserName(rs.getString("user_name"));
		user.setEmail(rs.getString("email"));
		user.setPassWord(rs.getString("password"));
		user.setPhoneNumber(rs.getString("phone_number"));
		user.setAddress(rs.getString("address"));
		user.setRole(rs.getString("role"));
		return user;
	}

	@Override
	public UserModel findByUsernameOrEmail(String identifier) {
		if (identifier == null || identifier.trim().isEmpty()) {
			return null;
		}
		String key = identifier.trim();
		String sql = "SELECT * FROM users WHERE user_name = ? OR LOWER(email) = LOWER(?) OR phone_number = ? LIMIT 1";
		try (Connection conn = DatabaseDAO.getConnection();
		     PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, key);
			ps.setString(2, key);
			ps.setString(3, key);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					return mapRow(rs);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	@Override
	public UserModel findByUsernameAndPassword(String userName, String passWord) {
		UserModel user = findByUsernameOrEmail(userName);
		if (user != null && PasswordUtil.checkPassword(passWord, user.getPassWord())) {
			return user;
		}
		return null;
	}

	@Override
	public UserModel findByUsername(String userName) {
		if (userName == null || userName.trim().isEmpty()) {
			return null;
		}
		String sql = "SELECT * FROM users WHERE LOWER(user_name) = LOWER(?) LIMIT 1";
		try (Connection conn = DatabaseDAO.getConnection();
		     PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, userName.trim());
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					return mapRow(rs);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	@Override
	public UserModel findByEmail(String email) {
		if (email == null || email.trim().isEmpty()) {
			return null;
		}
		String sql = "SELECT * FROM users WHERE LOWER(email) = LOWER(?) LIMIT 1";
		try (Connection conn = DatabaseDAO.getConnection();
		     PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, email.trim());
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					return mapRow(rs);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	@Override
	public UserModel findByPhone(String phone) {
		if (phone == null || phone.trim().isEmpty()) {
			return null;
		}
		String sql = "SELECT * FROM users WHERE phone_number = ? LIMIT 1";
		try (Connection conn = DatabaseDAO.getConnection();
		     PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, phone.trim());
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					return mapRow(rs);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	@Override
	public UserModel findById(int userId) {
		String sql = "SELECT * FROM users WHERE user_id = ?";
		try (Connection conn = DatabaseDAO.getConnection();
		     PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, userId);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					return mapRow(rs);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	@Override
	public List<UserModel> findAllUser() {
		List<UserModel> users = new ArrayList<>();
		String sql = "SELECT * FROM users";
		try (Connection conn = DatabaseDAO.getConnection();
		     PreparedStatement ps = conn.prepareStatement(sql);
		     ResultSet rs = ps.executeQuery()) {
			while (rs.next()) {
				users.add(mapRow(rs));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return users;
	}

	@Override
	public void insertUser(UserModel user) {
		String sql = "INSERT INTO users (user_name, email, password, phone_number, address, role) VALUES (?, ?, ?, ?, ?, ?)";
		try (Connection conn = DatabaseDAO.getConnection();
		     PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, user.getUserName());
			ps.setString(2, user.getEmail());
			ps.setString(3, user.getPassWord());
			ps.setString(4, user.getPhoneNumber());
			ps.setString(5, user.getAddress());
			ps.setString(6, user.getRole());
			ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	@Override
	public void updateUser(UserModel user) {
		String sql = "UPDATE users SET user_name=?, email=?, password=?, phone_number=?, address=?, role=? WHERE user_id=?";
		try (Connection conn = DatabaseDAO.getConnection();
		     PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, user.getUserName());
			ps.setString(2, user.getEmail());
			ps.setString(3, user.getPassWord());
			ps.setString(4, user.getPhoneNumber());
			ps.setString(5, user.getAddress());
			ps.setString(6, user.getRole());
			ps.setInt(7, user.getUserId());
			ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	@Override
	public void updatePassword(int userId, String hashedPassword) {
		String sql = "UPDATE users SET password = ? WHERE user_id = ?";
		try (Connection conn = DatabaseDAO.getConnection();
		     PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, hashedPassword);
			ps.setInt(2, userId);
			ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	@Override
	public boolean deleteUser(int userId) {
		String sql = "DELETE FROM users WHERE user_id = ?";
		try (Connection conn = DatabaseDAO.getConnection();
		     PreparedStatement stmt = conn.prepareStatement(sql)) {
			stmt.setInt(1, userId);
			int rowsAffected = stmt.executeUpdate();
			return rowsAffected > 0;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}
}
