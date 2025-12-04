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
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Pentagon Space Bank - Dashboard</title>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap');
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Poppins', sans-serif;
    }

    body {
      background: linear-gradient(to top, #0d47a1, #42a5f5);
      color: #333;
      min-height: 100vh;
    }

    /* Navbar */
    nav {
      background: rgba(244, 244, 244, 0.955);
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 10px 40px;
      box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
      backdrop-filter: blur(10px);
      position: relative;
      z-index: 5;
    }

    .logo {
      box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.137);
      border-radius: 50px;
      padding: 15px 20px;
      font-size: 22px;
      font-weight: 600;
      color: #0d47a1;
      letter-spacing: 1px;
    }

    .nav-links {
      display: flex;
      align-items: center;
      gap: 20px;
    }

    .nav-links a {
      text-decoration: none;
      color: #0d47a1;
      font-weight: 600;
      transition: 0.3s;
    }

    .nav-links a:hover {
      color: #1976d2;
    }

    /* Profile Dropdown (CSS only) */
    .profile {
      position: relative;
      display: inline-block;
    }

    .profile-btn {
      display: flex;
      align-items: center;
      gap: 8px;
      background: none;
      border: none;
      cursor: pointer;
      font-size: 16px;
      font-weight: 600;
      color: #0d47a1;
    }

    .profile-btn:hover {
      color: #1976d2;
    }

    .profile-icon {
      width: 30px;
      height: 30px;
      background-color: #0d47a1;
      color: white;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 16px;
      font-weight: 600;
    }

    .dropdown {
      position: absolute;
      right: 0;
      top: 45px;
      background-color: #fff;
      min-width: 220px;
      box-shadow: 0px 8px 20px rgba(0,0,0,0.2);
      border-radius: 12px;
      padding: 20px;
      z-index: 10;
      color: #0d47a1;
      opacity: 0;
      visibility: hidden;
      transform: translateY(-15px);
      transition: all 0.3s ease;
    }

    .profile:hover .dropdown {
      opacity: 1;
      visibility: visible;
      transform: translateY(0);
    }

    .dropdown p {
      margin: 8px 0;
      font-size: 14px;
    }

    .logout-btn {
      display: block;
      margin-top: 10px;
      text-align: center;
      background-color: #0d47a1;
      padding: 8px;
      border-radius: 8px;
      text-decoration: none;
      font-weight: 500;
      transition: background 0.3s ease;
    }

    .logout-btn:hover {
      background-color: #1976d2;
    }

    /* Dashboard */
    .dashboard {
      display: flex;
      flex-direction: column;
      align-items: center;
      margin-top: 50px;
      text-align: center;
      color: #fff;
    }

    .dashboard h1 {
      font-size: 32px;
      margin-bottom: 10px;
    }

    .dashboard p {
      font-size: 16px;
      margin-bottom: 40px;
      opacity: 0.9;
    }

    /* Card Section */
    .card-container {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
      gap: 25px;
      width: 100%;
      max-width: 1000px;
    }

    .card {
      background: rgba(255, 255, 255, 0.9);
      border-radius: 20px;
      padding: 30px 20px;
      text-align: center;
      color: #0d47a1;
      box-shadow: 0 10px 20px rgba(0, 0, 0, 0.389);
      transition: all 0.3s ease;
      cursor: pointer;
      backdrop-filter: blur(8px);
    }

    .card:hover {
      transform: translateY(-8px);
      box-shadow: 0 12px 25px rgba(0, 0, 0, 0.25);
      background: #e3f2fd;
    }

    .card h3 {
      font-size: 18px;
      font-weight: 600;
      margin-top: 15px;
    }

    footer {
      text-align: center;
      color: #fff;
      font-size: 13px;
      margin-top: 60px;
      opacity: 0.8;
    }

    @media (max-width: 768px) {
      .card-container {
        width: 90%;
      }
    }
  </style>
</head>
<body>

  <!-- Navbar -->
  <nav>
    <div class="logo">🏦 Pentagon Space Bank</div>
    <div class="nav-links">
      <a href="about.jsp" target="_blank">About</a>

      <div class="profile">
        <button class="profile-btn">
          <div class="profile-icon">🤖</div> Profile
        </button>
        <div class="dropdown">
          <% 
             int id = (Integer)session.getAttribute("id");
             String name = (String)session.getAttribute("name");
             String email = (String)session.getAttribute("email");
             Long phone = (Long)session.getAttribute("phone");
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

  <!-- Dashboard Section -->
  <section class="dashboard">
    <h1>Welcome, <%=name%>!</h1>
    <p>Manage your banking activities quickly and securely.</p>

    <div class="card-container">
      <div class="card" onclick="location.href='withdraw.jsp'">
        💸
        <h3>Withdraw</h3>
      </div>
      <div class="card" onclick="location.href='deposit.jsp'">
        💰
        <h3>Deposit</h3>
      </div>
      <div class="card" onclick="location.href='viewAccount.jsp'">
        💳
        <h3>View Account</h3>
      </div>
      <div class="card" onclick="location.href='transfer.jsp'">
        🔁
        <h3>Transfer</h3>
      </div>
      <form id="historyForm" action="TransactionHistory" method="post" style="display:none;"></form>      
      <div class="card" onclick="document.getElementById('historyForm').submit()">
        📜
        <h3>Transaction History</h3>
      </div>
    </div>
  </section>

  <footer>
    © 2025 Pentagon Space Bank | All Rights Reserved
  </footer>
</body>
</html>
