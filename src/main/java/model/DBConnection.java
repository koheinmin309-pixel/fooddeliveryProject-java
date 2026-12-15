package model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

	public Connection connection() throws ClassNotFoundException, SQLException {
		String url="jdbc:mysql://localhost:3306/delivery";
		String username="root";
		String password="1234";
//		Class.forName("con.mysql.jdbc.Driver");
		Class.forName("com.mysql.cj.jdbc.Driver");
		return DriverManager.getConnection(url,username,password);
	}
}
