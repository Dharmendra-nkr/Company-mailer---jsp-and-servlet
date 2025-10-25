<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>TechMail Corp - Login</title>
  <style>
    body {
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      /* MODIFIED: Set the background image */
      background-image: url('images/background.jpg');
      background-size: cover;
      background-position: center;
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
    }

    /* MODIFIED: New styles for the glass effect container */
    .login-container {
      width: 380px;
      padding: 40px;
      background: rgba(255, 255, 255, 0.1);
      box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.37);
      backdrop-filter: blur(10px);
      -webkit-backdrop-filter: blur(10px);
      border-radius: 15px;
      border: 1px solid rgba(255, 255, 255, 0.18);
      color: #fff;
    }

    .login-container h1 {
      text-align: center;
      margin-bottom: 30px;
      font-weight: 500;
    }

    /* MODIFIED: New styles for input fields with icons */
    .input-group {
      position: relative;
      margin-bottom: 25px;
    }
    .input-group label {
      position: absolute;
      top: 50%;
      left: 5px;
      transform: translateY(-50%);
      color: rgba(255, 255, 255, 0.7);
      transition: all .2s ease-in-out;
      pointer-events: none;
    }
    .input-group input {
      width: 100%;
      padding: 10px 10px 10px 5px;
      background: transparent;
      border: none;
      border-bottom: 1px solid rgba(255, 255, 255, 0.4);
      outline: none;
      color: #fff;
      font-size: 16px;
    }
    .input-group .icon {
      position: absolute;
      right: 8px;
      top: 50%;
      transform: translateY(-50%);
      color: rgba(255, 255, 255, 2);
    }
    .input-group input:focus ~ label,
    .input-group input:valid ~ label {
      top: -5px;
      font-size: 12px;
      color: #4CA1AF;
    }

    /* MODIFIED: New styles for the options row */
    .options {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 30px;
      font-size: 14px;
    }
    .options .remember-me {
      display: flex;
      align-items: center;
      gap: 5px;
    }
    .options a {
      color: rgba(255, 255, 255, 0.8);
      text-decoration: none;
    }
    .options a:hover {
      text-decoration: underline;
    }

    /* MODIFIED: New styles for the login button */
    .login-container button {
      width: 100%;
      padding: 12px;
      background: #fff;
      border: none;
      border-radius: 50px;
      color: #000;
      font-size: 16px;
      font-weight: bold;
      cursor: pointer;
      transition: 0.3s;
    }
    .login-container button:hover {
      background: #eee;
    }

    /* MODIFIED: New styles for the register link */
    .register-link {
      text-align: center;
      margin-top: 20px;
      font-size: 14px;
    }
    .register-link a {
      color: #4CA1AF;
      text-decoration: none;
      font-weight: bold;
    }

    /* Snackbar for error messages */
    #snackbar {
        visibility: hidden; min-width: 250px; background-color: #e74c3c;
        color: #fff; text-align: center; border-radius: 8px; padding: 14px;
        position: fixed; left: 50%; bottom: 30px; transform: translateX(-50%);
        z-index: 1000;
    }
    #snackbar.show {
        visibility: visible;
        animation: fadein 0.5s, fadeout 0.5s 2.5s;
    }
    .company-logo {
      display: block; /* Makes it take full width and allows margin auto for centering */
      margin: 0 auto 0px auto; /* Centers the logo and adds space below it */
      max-width: 250px; /* Adjust max-width as needed */
      height: auto;
      opacity: 0.9; /* Slightly transparent to blend with glass theme */
    }
    @keyframes fadein { from { bottom: 0; opacity: 0; } to { bottom: 30px; opacity: 1; } }
    @keyframes fadeout { from { bottom: 30px; opacity: 1; } to { bottom: 0; opacity: 0; } }
  </style>
</head>
<body>

  <div class="login-container">

    <img src="images/company_logo.png" alt="Company Logo" class="company-logo">
    <form action="LoginServlet" method="post">
      <div class="input-group">
        <input type="email" name="email" id="email" required>
        <label for="email">Email</label>
        <div class="icon">
          <svg height="18" viewBox="0 0 24 24" width="18" fill="currentColor"><path d="M22 6c0-1.1-.9-2-2-2H4c-1.1 0-2 .9-2 2v12c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6zm-2 0l-8 5-8-5h16zm0 12H4V8l8 5 8-5v10z"></path></svg>
        </div>
      </div>
      <div class="input-group">
        <input type="password" name="password" id="password" required>
        <label for="password">Password</label>
        <div class="icon">
          <svg height="18" viewBox="0 0 24 24" width="18" fill="currentColor"><path d="M18 8h-1V6c0-2.76-2.24-5-5-5S7 3.24 7 6v2H6c-1.1 0-2 .9-2 2v10c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V10c0-1.1-.9-2-2-2zm-6 9c-1.1 0-2-.9-2-2s.9-2 2-2 2 .9 2 2-.9 2-2 2zm3.1-9H8.9V6c0-1.71 1.39-3.1 3.1-3.1 1.71 0 3.1 1.39 3.1 3.1v2z"></path></svg>
        </div>
      </div>
      <div class="options">
        <label class="remember-me">
          <input type="checkbox" name="remember"> Remember me
        </label>
        <a href="#">Forgot Password?</a>
      </div>
      <button type="submit">Login</button>
      <div class="register-link">
        <p>Don't have an account? <a href="#">Register</a></p>
      </div>
    </form>
  </div>

  <c:if test="${not empty error}">
    <div id="snackbar" class="show">${error}</div>
    <script>
      window.addEventListener('DOMContentLoaded', (event) => {
        var x = document.getElementById("snackbar");
        setTimeout(function(){ x.className = x.className.replace("show", ""); }, 3000);
      });
    </script>
  </c:if>

</body>
</html>