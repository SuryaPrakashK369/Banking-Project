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


@WebServlet("/Withdraw")
public class WithdrawServlet extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		double amount=Double.parseDouble(req.getParameter("amount"));
		String message1="Amount Withdraw Successfull..";
		String message2="Amount Withdraw Unsuccessfull!!";
		HttpSession session=req.getSession();
		AccountUser au=new AccountUser();
		
		try {
			String result = DBLogic.withdraw(amount);
			if(result=="withdraw success") 
			{
				session.setAttribute("message",message1);
				session.setAttribute("balance",au.getBalance());
				resp.sendRedirect("withdraw.jsp");
			}
			else if(result=="insufficient balance"){
				
				session.setAttribute("message", "Insufficient Balance!");
				resp.sendRedirect("withdraw.jsp");
			}
            else if(result=="no record found"){
				
				session.setAttribute("message", "Oops, No record found!");
				resp.sendRedirect("withdraw.jsp");
			}
			else {
				session.setAttribute("message",message2);
				resp.sendRedirect("withdraw.jsp");
			}
		} catch (SQLException | ClassNotFoundException e) {
			
			e.printStackTrace();
		}
		
	}

}
