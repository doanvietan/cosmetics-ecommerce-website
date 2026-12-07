package com.javaweb.dao.impl;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

import javax.sql.DataSource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

/**
 * DatabaseDAO bridges Spring Boot's HikariCP DataSource with legacy DAO methods
 * while maintaining backward compatibility.
 */
@Component
public class DatabaseDAO {

	private static DataSource staticDataSource;

	static {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			e.printStackTrace();
		}
	}

	@Autowired(required = false)
	public void setDataSource(DataSource dataSource) {
		DatabaseDAO.staticDataSource = dataSource;
	}

	public static Connection getConnection() {
		if (staticDataSource != null) {
			try {
				return staticDataSource.getConnection();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		try {
			String url = "jdbc:mysql://127.0.0.1:3306/cosmetics_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC&characterEncoding=UTF-8";
			String user = "root";
			String pass = "";
			return DriverManager.getConnection(url, user, pass);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}
}
