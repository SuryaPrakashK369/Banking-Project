package com.psbank.model;

import java.sql.*;

import java.util.*;

import com.psbank.DBConnection.*;

public class DBLogic {
	
	public static Connection con;
	public static PreparedStatement ps; 
	public static int id;

	public static boolean createAccount(String name,String email,long phone,String password) throws ClassNotFoundException, SQLException{
		
		con = DBConnect.getMeConnection();
		String iqry = "insert into bankinfo(name,email,phone,password) values(?,?,?,?)";
		    ps = con.prepareStatement(iqry);
		    ps.setString(1, name);
		    ps.setString(2, email);
		    ps.setLong(3, phone);
		    ps.setString(4, password);
		    int rs = ps.executeUpdate();
		    if (rs > 0) {
		      return true;
		    }
		    else {
		      return false;
		    }
	}
	
	 public static AccountUser login(String email,String password) throws ClassNotFoundException, SQLException {
		   
		    String sqry = "select * from bankinfo where email=? and password=?";
		    con = DBConnect.getMeConnection();
		    ps = con.prepareStatement(sqry);

		    ps.setString(1, email);
		    ps.setString(2, password);

		    ResultSet rs = ps.executeQuery();
		    if (rs.next()) {
		     id=rs.getInt("id");
		     String name=rs.getString("name");
		     String mail=rs.getString("email");
		     long phone=rs.getLong("phone");
		     String pwd=rs.getString("password");
		     double bal=rs.getDouble("balance");
		     
		     
		     AccountUser au=new AccountUser();
		 
		     au.setId(id);
		     au.setName(name);
		     au.setEmail(mail);
		     au.setPhone(phone);
		     au.setPassword(pwd);
		     au.setBalance(bal);
		     
		     return au;
		     

		    } else {
		      
		    	return null;
		    }

		  }
	 
	 // method for depositing amount
	 public static boolean deposit(double amount) throws ClassNotFoundException, SQLException {
			
		
		    String uqry = "update bankinfo set balance=balance+? where id=?";
		    ps = con.prepareStatement(uqry);
		    ps.setDouble(1, amount);
		    ps.setInt(2, id);

		    int res = ps.executeUpdate();
		    if (res > 0) {
		     DBConnect.getMeConnection();
		     String qry="select balance from bankinfo where id=?";
		     ps= con.prepareStatement(qry);
		     ps.setInt(1, id);
		     ResultSet rs=ps.executeQuery();
		     
		     if(rs.next()) {
		     double bal=rs.getDouble("balance");
		     AccountUser au=new AccountUser();
		     au.setBalance(bal);
		     createTransactionHistory("deposited",amount,id);
		     }
		    
		     return true;

		    } else {
		      return false;
		    }
		
	}
	 
	 
	 public static String withdraw(double amount) throws SQLException, ClassNotFoundException {
			
		
		 String sqry="select balance from bankinfo where id=?";
		 ps=con.prepareStatement(sqry);
		 ps.setInt(1, id);
		 ResultSet rs=ps.executeQuery();
		 if(rs.next()) {
			 if(amount<=rs.getDouble("balance")) {
				 String uqry="update bankinfo set balance=balance-? where id=?";
				 ps=con.prepareStatement(uqry);
				 ps.setDouble(1, amount);
				 ps.setInt(2, id);
				 int res=ps.executeUpdate();
				 if (res > 0) {
					 
					 DBConnect.getMeConnection();
				     String qry="select balance from bankinfo where id=?";
				     ps= con.prepareStatement(qry);
				     ps.setInt(1, id);
				     ResultSet rs1=ps.executeQuery();
				     
				     if(rs1.next()) {
				     double bal=rs1.getDouble("balance");
				     AccountUser au=new AccountUser();
				     au.setBalance(bal);
				     createTransactionHistory("withdrawn",amount,id);
				     }
				     
					 return "withdraw success";

			        } 
				 else {
			          return "withdraw Failed";
			        }
			      } 
			 else {
			        return "insufficient balance";
			      }
			    }
		 else {
			      return "no record found";
			    }
				 
			 }
	 
	 
	 public static String transferAmount(int recId, double amount) throws SQLException, ClassNotFoundException {
			
		
		 try {
			 String sqry1="select id from bankinfo where id=?";
			 ps=con.prepareStatement(sqry1);
			 ps.setInt(1,recId);
			 ResultSet re=ps.executeQuery();
			 if(re.next()) {
				 con.setAutoCommit(false); 			 
				 String sqry="select balance from bankinfo where id=?";
				 ps=con.prepareStatement(sqry);
				 ps.setInt(1, id);
				 ResultSet rs=ps.executeQuery();
				 if(rs.next()) {
				 if(amount<=rs.getDouble("balance")) {
				 String uqry="update bankinfo set balance=balance-? where id=?";			 
				 ps=con.prepareStatement(uqry);
				 ps.setDouble(1, amount);
				 ps.setInt(2, id);
				 int r=ps.executeUpdate();
				 if(r>0) {
					 
					 DBConnect.getMeConnection();
				     String qry="select balance from bankinfo where id=?";
				     ps= con.prepareStatement(qry);
				     ps.setInt(1, id);
				     ResultSet rs1=ps.executeQuery();
				     
				     if(rs1.next()) {
				     double bal=rs1.getDouble("balance");
				     AccountUser au=new AccountUser();
				     au.setBalance(bal);	
				     createTransactionHistory("debited",amount,id);
				     }
				     else {
				    	 return "No record Found!!";
				     }			
					 
					  
					 String qry1="update bankinfo set balance=balance+? where id=?";
					 ps=con.prepareStatement(qry1);
					 ps.setDouble(1, amount);
					 ps.setInt(2, recId);
					 int res=ps.executeUpdate();
					 if(res>0) {
			             createTransactionHistory("credited",amount,recId);
					 }
					 else {
						 return "No record Found!!";
					 }
					
				 }
				 else {
					 return "Amount Transfer Failed!!";
				 }
				 
				  return "Transaction Successfully Completed..";	
			 }
				 else {
				        return "insufficient balance";
				      }
			 }
			 }
			 
			 else {
				 return "Invalid Account Id!!";
			 }
			 
			 
		
		 }
		 
		 catch(SQLException e){
			 try {
				 con.rollback();
			 }
			 catch(SQLException e1) {
				 e1.printStackTrace();
			 }
			 
		 }
		 finally {
			 try {
				 con.setAutoCommit(true);
			 }
			 catch(SQLException e) {
				 e.printStackTrace();
			 }
		 }
		 return "Transaction Successfully Completed..";
			 
		 }
	
	 
	 public static void createTransactionHistory(String type, double amnt, int id) throws SQLException {
		 String iqry = "insert into transactioninfo(transaction_type,amount,acc_id,transaction_date) values(?,?,?,now())";
		    ps = con.prepareStatement(iqry);
		    ps.setString(1, type);
		    ps.setDouble(2, amnt);
		    ps.setInt(3, id);
		    int res = ps.executeUpdate();
		
	}
	 
	 public static List<TransactionHistory> transactionHistory(int id) throws SQLException {
		 
		 List<TransactionHistory> list = new ArrayList<>();
		 String qry="select * from transactioninfo where acc_id=? order by transaction_date desc";
		 ps = con.prepareStatement(qry);
		 ps.setInt(1, id);
		 ResultSet rs= ps.executeQuery();
		 
		 while(rs.next()) {
			 
			 TransactionHistory th=new TransactionHistory();			 
			 th.setTransactionId(rs.getInt("transaction_id"));
			 th.setTransactionType(rs.getString("transaction_type"));
			 th.setAmount(rs.getDouble("amount"));
			 th.setAcc_id(rs.getInt("acc_id"));
			 th.setTransactionDate(rs.getString("transaction_date"));
			 
			 list.add(th);
			 
		 }
		 	
		return list;
	}
		 
		
	 }

