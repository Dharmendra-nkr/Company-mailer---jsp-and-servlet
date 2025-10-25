<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<%
    // Security Check: Redirect to login if user is not in session.
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>NexaMail - Home</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }
        body, html {
            height: 100%;
            font-family: 'Segoe UI', system-ui, sans-serif;
            color: #ffffff;
            background-image: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), url('images/home-background.jpg');
            background-size: cover;
            background-position: center;
            overflow: hidden;
            display: flex;
            flex-direction: column;
        }

        /* Top navigation bar */
        .top-nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 40px;
            background: rgba(0,0,0,0.2);
            flex-shrink: 0; /* Prevents nav from shrinking */
        }
        .brand {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        .brand img {
            height: 40px; /* Adjust logo height */
        }
        .brand-text h1 {
            font-size: 24px;
            font-weight: 600;
            margin: 0;
        }
        .brand-text p {
            font-size: 12px;
            opacity: 0.8;
            font-weight: 300;
            margin: 0;
        }
        .nav-right {
            display: flex;
            align-items: center;
            gap: 25px;
        }
        .live-clock {
            font-size: 16px;
            font-weight: 500;
        }
        .nav-actions a, .nav-actions button {
            color: white;
            text-decoration: none;
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            padding: 8px 15px;
            border-radius: 8px;
            font-weight: 500;
            cursor: pointer;
            transition: background-color 0.2s;
        }
        .nav-actions a:hover, .nav-actions button:hover {
            background: rgba(255, 255, 255, 0.2);
        }
        .nav-actions form {
            margin: 0;
        }
        
        /* Main hero content section */
        .hero {
            flex-grow: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            padding: 20px;
            text-shadow: 0 2px 10px rgba(0,0,0,0.5);
        }
        .hero-title {
            font-size: 64px;
            font-weight: 600;
        }
        .hero-subtitle {
            font-size: 24px;
            font-weight: 300;
            margin-top: 10px;
            opacity: 0.9;
        }
        .hero-button {
            margin-top: 40px;
            background: #5D9CEC;
            color: white;
            border: none;
            padding: 15px 40px;
            font-size: 18px;
            font-weight: 500;
            border-radius: 50px;
            cursor: pointer;
            text-decoration: none;
            box-shadow: 0 4px 20px rgba(0,0,0,0.25);
            transition: background-color 0.2s, transform 0.2s;
        }
        .hero-button:hover {
            background-color: #4A89DC;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>

    <nav class="top-nav">
        <div class="brand">
            <img src="images/company_logo.png" alt="NexaMail Logo">
            <div class="brand-text">
                <h1>NexaMail</h1>
                <p>Empowering Communication</p>
            </div>
        </div>
        <div class="nav-right">
            <div id="live-clock" class="live-clock"></div>
            <div class="nav-actions">
                <a href="sendmail.jsp">Compose</a>
                <form action="LogoutServlet" method="post" style="display:inline;">
                    <button type="submit">Logout</button>
                </form>
            </div>
        </div>
    </nav>

    <main class="hero">
        <h1 class="hero-title">Good Morning!</h1>
        <p class="hero-subtitle">Let's check your inbox, ${sessionScope.user}</p>
        <a href="inbox" class="hero-button">Check Inbox</a>
    </main>

    <script>
        // JavaScript for the live clock
        function updateClock() {
            const now = new Date();
            const timeString = now.toLocaleTimeString('en-US', {
                timeZone: 'Asia/Kolkata', hour: '2-digit', minute: '2-digit', hour12: true
            });
            const dateString = now.toLocaleDateString('en-GB', {
                weekday: 'long', day: 'numeric', month: 'short'
            });
            document.getElementById('live-clock').textContent = `${dateString}, ${timeString}`;
        }
        updateClock();
        setInterval(updateClock, 1000);
    </script>

</body>
</html>