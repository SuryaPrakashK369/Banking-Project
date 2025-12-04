<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Pentagon Space Bank - Signup</title>
 <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap');

    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Poppins', sans-serif;
    }

    body {
      height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      background: linear-gradient(to top, #0d47a1, #42a5f5);
    }

    .container {
      background: rgba(255, 255, 255, 0.95);
      padding: 40px 50px;
      border-radius: 20px;
      height:90%;
      width: 32%;
      box-shadow: 0 15px 30px rgba(0, 0, 0, 0.49);
      text-align: center;
      animation: fadeIn 1s ease;
      backdrop-filter: blur(10px);
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(-30px); }
      to { opacity: 1; transform: translateY(0); }
    }

    h2 {
      /* border: 3px solid #1ea10d7b; */
      box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.137);
      border-radius: 50px;
      padding: 14px;
      font-size: 24px;
      color: #0d47a1;
      margin-bottom: 10px;
    }

    p {
      color: #555;
      margin-bottom: 20px;
      font-size: 12px;
    }

    .form-group {
      margin-bottom: 12px;
      text-align: left;
    }

    input {
      width: 100%;
      padding: 12px 14px;
      border: 1.5px solid #ccc;
      border-radius: 30px;
      font-size: 12px;
      outline: none;
      transition: 0.3s;
    }

    input:focus {
      border-color: #2196f3;
      box-shadow: 0 0 5px rgba(33, 150, 243, 0.3);
    }

    .btn {
       width: 100%;
      padding: 14px;
      background: linear-gradient(135deg, #66bb6a, #81c784);
      border: none;
      border-radius: 30px;
      color: #fff;
      font-size: 15px;
      font-weight: 500;
      cursor: pointer;
      margin-top: 20px;
      transition: all 0.3s ease;
      box-shadow: 0 4px 10px rgba(102, 187, 106, 0.4);
    }

    .btn:hover {
      background: linear-gradient(135deg, #43a047, #66bb6a);
      transform: scale(1.03);
    }

    .login-link {
      margin-top: 20px;
      font-size: 12px;
      color: #555;
    }

    .login-link a {
      color: #0d47a1;
      font-weight: 600;
      text-decoration: none;
      transition: 0.3s;
    }

    .login-link a:hover {
      color: #1565c0;
      text-decoration: underline;
    }
  </style>
</head>
<body>
 <div class="container">
    <h2>Create Your Account</h2>
    <p>Join Pentagon Space Bank and experience secure banking.</p>

    <form action="signup" method="post">
      <div class="form-group">
        <input type="text" id="name" name="name" placeholder="Enter your Full Name" required />
      </div>

      <div class="form-group">
        <input type="email" id="email" name="email" placeholder="Enter your Email" required />
      </div>

      <div class="form-group">
        <input type="tel" id="phone" name="phone" placeholder="Enter your Phone Number" required />
      </div>

      <div class="form-group">
        <input type="password" id="password" name="password" placeholder="Create a Strong Password" required />
      </div>

      <button type="submit" class="btn">Signup</button>

      <div class="login-link">
        Already have an account? <a href="login.jsp">Login here</a>
      </div>
    </form>
  </div>
</body>
</html>