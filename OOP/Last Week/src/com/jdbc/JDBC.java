package com.jdbc;
import java.sql.*;

public class JDBC {
	String DB_URL = "jdbc:mysql://localhost:3306/mydatabase";
	String username = "root";
	String password = "abc";
	
	public void connect(String url, String user, String password) {
		Connection conn = null;
		Statement statment = null;
		ResultSet rs = null;
		
		try {
			conn = DriverManager.getConnection(url, user, password); // static method
			String query = "Select id, name from Student";
			rs = statment.executeQuery(query);
			while (rs.next()) {
				int id = rs.getInt("id");
				String name = rs.getString("name");
				System.out.println("name: " + name + " id: " + id);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			try {
				conn.close();
				statment.close();
				rs.close();
			} catch (Exception e) {
				e.printStackTrace();
			}
		}
	}
	
	public ResultSet generalConnect(String url, String user, String password, String query) {
		Connection conn = null;
		Statement  stmt = null;
		ResultSet rs = null;
		
		try {
			conn = DriverManager.getConnection(url, user, password);
			rs = stmt.executeQuery(query);
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			try {
				conn.close();
				stmt.close();
				rs.close();
			} catch (Exception e) {
				e.printStackTrace();
			}
		}
		
		return rs;
	}
	public static void main(String[] args) {
		// TODO Auto-generated method stub
		
	}

}
