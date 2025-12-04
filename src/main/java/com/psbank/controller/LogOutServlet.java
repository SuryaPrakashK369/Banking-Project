package com.psbank.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/LogOut")
public class LogOutServlet extends HttpServlet {
	 protected void doGet(HttpServletRequest request, HttpServletResponse response)
		        throws ServletException, IOException {
		        
		        // Invalidate session
		        HttpSession session = request.getSession(false);
		        if (session != null) {
		            session.invalidate();
		        }
		        
		        // Prevent caching
		        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
		        response.setHeader("Pragma", "no-cache"); // HTTP 1.0
		        response.setDateHeader("Expires", 0); // Proxies
		        
		        // Redirect to login page
		        response.sendRedirect("login.jsp");
		    }
}
