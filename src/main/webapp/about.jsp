<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
    response.setHeader("Pragma", "no-cache"); // HTTP 1.0
    response.setDateHeader("Expires", 0); // Proxies

    // Prevent access if user not logged in
    if (session.getAttribute("name") == null) {
        response.sendRedirect("login.jsp");
    }
%>
    
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>About - Pentagon Space Bank</title>
  <style>
    body {
      background: linear-gradient(to top, #0d47a1, #42a5f5);
      font-family: 'Poppins', sans-serif;
      color: #0d47a1;
      padding: 50px;
      text-align: center;
    }

    .container {
      background: rgba(255,255,255,0.95);
      border-radius: 20px;
      padding: 50px;
      box-shadow: 0 8px 25px rgba(0,0,0,0.3);
      max-width: 800px;
      margin: auto;
    }

    h2 {
      color: #0d47a1;
      margin-bottom: 20px;
    }

    p {
      line-height: 1.8;
      font-size: 15px;
    }

    .btn-home {
      display: inline-block;
      margin-top: 30px;
      text-decoration: none;
      color: white;
      background: #0d47a1;
      padding: 10px 25px;
      border-radius: 10px;
      font-weight: 500;
      transition: background 0.3s;
    }

    .btn-home:hover {
      background: #1976d2;
    }
  </style>
</head>
<body>
  <div class="container">
    <% String name = (String)session.getAttribute("name"); %>
    <h2> Welcome to Pentagon Space Bank, <%=name%>!</h2>
    <p>
      Pentagon Space Bank is a trusted digital banking platform designed to make your financial management easy, secure, and transparent.
      We provide services such as deposits, withdrawals, fund transfers, and account management with the best-in-class technology and data security.
    </p>
    <p>
      Our mission is to empower customers with efficient banking solutions that fit the modern lifestyle. With Pentagon Space Bank,
      you can experience fast, reliable, and smart financial services.
    </p>

    <a href="dashboard.jsp" class="btn-home">🏠 Back to Dashboard</a>
  </div>
</body>
</html>
