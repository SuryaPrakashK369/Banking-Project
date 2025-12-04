package com.psbank.controller;

import java.io.IOException;

import java.sql.SQLException;

import com.psbank.model.AccountUser;
import com.psbank.model.DBLogic;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String email=req.getParameter("email");
		String pass=req.getParameter("password");
		AccountUser au=new AccountUser();		
		
		try {
			
			AccountUser acc=DBLogic.login(email, pass);
			if(acc!=null) {
				HttpSession session = req.getSession();
				
				session.setAttribute("id", acc.getId());
				session.setAttribute("name",acc.getName());
				session.setAttribute("email",acc.getEmail());
				session.setAttribute("phone",acc.getPhone());
				session.setAttribute("balance",acc.getBalance());
				
				resp.sendRedirect("dashboard.jsp");
			}
			
		} catch (ClassNotFoundException | SQLException e) {
			e.printStackTrace();
		}
		
		
		
	}

}
