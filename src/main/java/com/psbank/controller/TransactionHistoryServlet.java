package com.psbank.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.psbank.model.DBLogic;
import com.psbank.model.TransactionHistory;


@WebServlet("/TransactionHistory")
public class TransactionHistoryServlet extends HttpServlet {
	

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	
		HttpSession session = req.getSession();
		int accNum=(Integer)session.getAttribute("id");
		
	    try {
			List<TransactionHistory> history=DBLogic.transactionHistory(accNum);
			
			if(history!=null) {
				
				RequestDispatcher rd = req.getRequestDispatcher("transactionhistory.jsp");
				session.setAttribute("history", history);
				rd.forward(req, resp);
			}
			else {
				RequestDispatcher rd = req.getRequestDispatcher("transactionhistory.jsp");
				session.setAttribute("history", "Oops, No records Found!!");
				rd.forward(req, resp);
				
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
}
