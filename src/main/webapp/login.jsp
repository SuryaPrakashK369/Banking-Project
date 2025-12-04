<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Pentagon Space Bank - Login</title>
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
      padding: 50px;
      border-radius: 20px;
      height: 85%;
      width: 32%;
      box-shadow: 0 15px 30px rgba(0, 0, 0, 0.459);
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
      font-size: 26px;
      color: #0d47a1;
      margin-bottom: 10px;
    }

    p {
      color: #555;
      margin-bottom: 30px;
      font-size: 13px;
    }

    .form-group {
      margin-bottom: 18px;
      text-align: left;
    }

    input {
      width: 100%;
      padding: 12px 14px;
      border: 1.5px solid #ccc;
      border-radius: 30px;
      font-size: 13px;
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

    .extra-links p{
      margin-top: 20px;
      margin-bottom:30px;
      font-size: 12px;
      color: #555;
    }

    .extra-links a {
      color: #0d47a1;
      font-weight: 600;
      text-decoration: none;
      transition: 0.3s;
    }

    .extra-links a:hover {
      color: #1565c0;
      text-decoration: underline;
    }
  </style>
</head>
<body>
  <div class="container">
    <h2>Welcome back!</h2>
    <p>Login to your Pentagon Space Bank account</p>

    <form action="login" method="post">
      <div class="form-group">
        <input type="email" id="email" name="email" placeholder="Enter your Email" required />
      </div>

      <div class="form-group">
        <input type="password" id="password" name="password" placeholder="Enter your Password" required />
      </div>

      <button type="submit" class="btn">Login</button>

      <div class="extra-links">
        <p><a href="#">Forgot Password?</a></p>
        <p>Don’t have an account? <a href="signup.jsp">Signup</a></p>
      </div>
    </form>
  </div>
</body>
</html>
