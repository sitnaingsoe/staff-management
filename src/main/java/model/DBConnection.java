package model;
import java.sql.*;
public class DBConnection {
	
	public Connection connection() throws ClassNotFoundException, SQLException {
		 String url = "jdbc:mysql://localhost:3306/staffinfo";
	      String username = "root";
	      String password = "221B";
		 Class.forName("com.mysql.jdbc.Driver");
		return DriverManager.getConnection(url,username,password);
	}
      
}