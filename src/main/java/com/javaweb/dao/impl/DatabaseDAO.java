package com.javaweb.dao.impl;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseDAO {

	static {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			System.out.println("Đã load JDBC driver.");
		} catch (ClassNotFoundException e) {
			e.printStackTrace();
		}
	}

	public static Connection getConnection() {
		try {
			String url = "jdbc:mysql://127.0.0.1:3306/dacs2";
			String user = "root";
			String pass = "";
			return DriverManager.getConnection(url, user, pass);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}
}