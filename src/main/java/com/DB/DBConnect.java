package com.DB;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnect {

	public static Connection getConn() {
		Connection conn = null;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");

			String url = System.getenv("DB_URL");
			String user = System.getenv("DB_USER");
			String pass = System.getenv("DB_PASS");

			// Local fallback (jab laptop par run karoge)
			if (url == null || url.isEmpty()) {
				url = "jdbc:mysql://localhost:3306/ebook-app";
				user = "root";
				pass = "Root";
			}

			conn = DriverManager.getConnection(url, user, pass);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return conn;
	}

}