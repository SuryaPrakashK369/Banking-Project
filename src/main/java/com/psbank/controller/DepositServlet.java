package com.psbank.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;

import com.psbank.model.AccountUser;
import com.psbank.model.DBLogic;

@WebServlet("/Deposit")
public class DepositServlet extends HttpServlet {
	 
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws IOException {
		
		double amount = Double.parseDouble(req.getParameter("amount"));
		String message1="Amount Deposited Successfully..";
		String message2="Amount Deposit Unsuccessfull!!";
		HttpSession session=req.getSession();
		AccountUser au=new AccountUser();
		
		try {
			boolean result = DBLogic.deposit(amount);
			if(result==true) 
			{
				session.setAttribute("message",message1);
				session.setAttribute("balance",au.getBalance());
				res.sendRedirect("deposit.jsp");
			}
			else {
				session.setAttribute("message",message2);
				res.sendRedirect("deposit.jsp");
			}
		} catch (ClassNotFoundException | SQLException e) {
			
			e.printStackTrace();
		}
		
		
	}

}
