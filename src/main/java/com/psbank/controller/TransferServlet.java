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

@WebServlet("/Transfer")
public class TransferServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		int receiverId = Integer.parseInt(req.getParameter("receiverId"));
		double amount = Double.parseDouble(req.getParameter("amount"));
		AccountUser au= new AccountUser();
		HttpSession session = req.getSession();
		try {
			String result=DBLogic.transferAmount(receiverId, amount);
			if(result=="Transaction Successfully Completed..") {
				session.setAttribute("message","Amount Successfully Transfered..");
				session.setAttribute("balance",au.getBalance());
				resp.sendRedirect("transfer.jsp");
			}
			else if(result== "Amount Transfer Failed!!") {
				session.setAttribute("message","Amount Transfer Failed!!");
				session.setAttribute("balance",au.getBalance());
				resp.sendRedirect("transfer.jsp");
			}
            else if(result=="insufficient balance"){
				
				session.setAttribute("message", "Insufficient Balance!");
				resp.sendRedirect("transfer.jsp");
			}
            else if(result=="Invalid Account Id!!"){
            	session.setAttribute("message", "Invalid Account Id!!");
				resp.sendRedirect("transfer.jsp");
            }
			else {
				session.setAttribute("message","Oops, There is an issue with the Transaction!!");
				session.setAttribute("balance",au.getBalance());
				resp.sendRedirect("transfer.jsp");
			}
		} 
		catch (ClassNotFoundException | SQLException e) {
			e.printStackTrace();
		}
		
	}
}
