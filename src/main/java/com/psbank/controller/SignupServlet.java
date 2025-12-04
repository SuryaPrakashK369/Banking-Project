package com.psbank.controller;

import java.io.IOException;

import java.sql.SQLException;

import com.psbank.model.DBLogic;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/signup")
public class SignupServlet extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String name = req.getParameter("name");
		String email = req.getParameter("email");
		long phone = Long.parseLong(req.getParameter("phone"));
		String password = req.getParameter("password");
	
		if(name!=null) {
			try {
				boolean result= DBLogic.createAccount(name, email, phone, password);
				if(result==true) {
					resp.sendRedirect("login.jsp?name="+name);
				}
				else {
					resp.sendRedirect("index.html");
				}
				
			} catch (ClassNotFoundException | SQLException e) {
				e.printStackTrace();
			} 
		}
	}

}