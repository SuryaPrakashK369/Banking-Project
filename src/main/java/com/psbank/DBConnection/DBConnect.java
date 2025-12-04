package com.psbank.DBConnection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnect {

	public static Connection getMeConnection() throws ClassNotFoundException, SQLException{
	    Class.forName("com.mysql.cj.jdbc.Driver");
	    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/pentagonbank","root","surya369");
	    return con;
	  }

}
