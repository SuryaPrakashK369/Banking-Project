<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*,com.psbank.model.TransactionHistory" %>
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
  <title>Transaction History - Pentagon Space Bank</title>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap');
    *{margin:0;padding:0;box-sizing:border-box;font-family:'Poppins',sans-serif;}
    body{background:linear-gradient(to top,#0d47a1,#42a5f5);color:#fff;min-height:100vh;display:flex;flex-direction:column;}
    nav{background:rgba(244,244,244,0.95);display:flex;justify-content:space-between;align-items:center;padding:10px 40px;box-shadow:0 4px 10px rgba(0,0,0,0.1);}
    .logo{font-size:22px;font-weight:600;color:#0d47a1;}
    .nav-links{display:flex;align-items:center;gap:20px;}
    .nav-links a{text-decoration:none;color:#0d47a1;font-weight:600;}
    .profile{position:relative;display:inline-block;}
    .profile-btn{display:flex;align-items:center;gap:8px;background:none;border:none;cursor:pointer;font-weight:600;color:#0d47a1;}
    .profile-icon{width:30px;height:30px;background:#0d47a1;color:#fff;border-radius:50%;display:flex;align-items:center;justify-content:center;}
    .dropdown{position:absolute;right:0;top:45px;background:#fff;min-width:220px;box-shadow:0 8px 20px rgba(0,0,0,0.2);border-radius:12px;padding:20px;opacity:0;visibility:hidden;transition:all 0.3s ease;}
    .profile:hover .dropdown{opacity:1;visibility:visible;}
    .dropdown p{margin:8px 0;font-size:14px;color:#0d47a1;}
    .logout-btn{display:block;text-align:center;background:#0d47a1;padding:8px;border-radius:8px;color:white;text-decoration:none;font-weight:500;margin-top:10px;}
    .logout-btn:hover{background:#1976d2;}
    .container{max-width:800px;margin:auto;margin-top:80px;background:rgba(255,255,255,0.95);border-radius:20px;box-shadow:0 10px 25px rgba(0,0,0,0.3);padding:40px;color:#0d47a1;animation:fadeIn 0.8s ease;}
    table{width:100%;border-collapse:collapse;margin-top:20px;}
    th,td{padding:12px;text-align:left;border-bottom:1px solid #ccc;}
    th{background:#0d47a1;color:#fff;}
    @keyframes fadeIn{from{opacity:0;transform:translateY(20px);}to{opacity:1;transform:translateY(0);}}
    .get-history-btn{
      display:block;
      margin:20px auto 0;
      padding:10px 20px;
      background:#0d47a1;
      color:#fff;
      border:none;
      border-radius:8px;
      cursor:pointer;
      font-size:15px;
      font-weight:500;
      transition:background 0.3s ease;
    }
    .get-history-btn:hover{background:#1976d2;}
    footer{text-align:center;margin-top:auto;padding:20px;font-size:13px;color:white;opacity:0.8;}
  </style>
</head>
<body>
<nav>
  <div class="logo">🏦 Pentagon Space Bank</div>
  <div class="nav-links">
    <a href="dashboard.jsp">Go to Dashboard</a>
    <div class="profile">
      <button class="profile-btn"><div class="profile-icon">🤖</div>Profile</button>
      <div class="dropdown">
        <% 
          int id=(Integer)session.getAttribute("id");
          String name=(String)session.getAttribute("name");
          String email=(String)session.getAttribute("email");
          Long phone=(Long)session.getAttribute("phone");
        %>
        <p><strong>Acc.No:</strong> <%=id%></p>
        <p><strong>Name:</strong> <%=name%></p>
        <p><strong>Email:</strong> <%=email%></p>
        <p><strong>Phone:</strong> <%=phone%></p>
        <a href="logout.jsp" class="logout-btn" style="color:white;">Logout</a>
      </div>
    </div>
  </div>
</nav>

<div class="container">
  <h2>📜 Transaction History</h2>
  
  <!-- Form to get transaction history -->
  <!-- <form action="TransactionHistory" method="post">
    <button type="submit" class="get-history-btn">Click here to get your Transaction History</button>
  </form>

  <!-- Transaction table -->
  <table>
    <tr>
      <th>Date</th>
      <th>Type</th>
      <th>Amount</th>
      <th>Account Id</th>
      <th>Status</th>
    </tr>
    <%
      List<TransactionHistory> history = (List<TransactionHistory>)session.getAttribute("history");
      if(history != null && !history.isEmpty()){
        for(TransactionHistory th : history){
    %>
      <tr>
        <td><%=th.getTransactionDate()%></td>
        <td><%=th.getTransactionType()%></td>
        <td>₹ <%=th.getAmount()%></td>
        <td><%=th.getAcc_id()%></td>
        <td>Completed</td>
      </tr>
    <% }} else { %>
      <tr><td colspan="5" style="text-align:center;color:#999;">No transactions yet.</td></tr>
    <% } %>
  </table>
</div>

<footer>© 2025 Pentagon Space Bank | All Rights Reserved</footer>
</body>
</html>
