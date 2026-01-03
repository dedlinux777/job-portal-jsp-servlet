package com.jobportal.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
	private static Connection conn;

	public static Connection getConn() {
		Connection conn = null;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/job_portal", "root", "Dedlinux@14052005");
		} catch (Exception e) {
			e.printStackTrace(); // 🔥 THIS IS CRITICAL
		}
		return conn;
	}

}
