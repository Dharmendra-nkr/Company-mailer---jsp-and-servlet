<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%-- MODIFIED: Added the JSTL tag library, which is required for the pop-up messages --%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<%
    // Redirect to login if user not in session
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Send Mail - TechMail Corp</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f7f9;
            margin: 0; padding: 0;
        }
        header {
            background: linear-gradient(135deg, #4CA1AF, #2C3E50);
            color: white;
            padding: 20px;
            text-align: center;
        }
        header h1 { margin: 0; font-size: 30px; }
        .container {
            max-width: 700px;
            margin: 30px auto;
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        }
        .container h2 { color: #2C3E50; margin-bottom: 20px; }
        input[type=text], input[type=email], textarea {
            width: 100%;
            padding: 12px 15px;
            margin: 10px 0 20px 0;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 14px;
        }
        textarea { resize: vertical; min-height: 150px; }
        button {
            background: linear-gradient(135deg, #4CA1AF, #2C3E50);
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            font-weight: bold;
            transition: 0.3s;
        }
        button:hover {
            background: linear-gradient(135deg, #2C3E50, #4CA1AF);
        }
        .message-box {
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 8px;
            text-align: center;
            font-weight: bold;
        }
        .success {
            /* This was your existing success style, which is great */
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        /* MODIFIED: Added a new style for the red error pop-up */
        .error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
    </style>
</head>
<body>

<header>
    <h1>Send Mail - TechMail Corp</h1>
</header>

<div class="container">
    <h2>Compose New Mail</h2>

    <%-- MODIFIED: Replaced the old code with this block to handle both success and error messages from the servlet. --%>
    <c:if test="${not empty successMessage}">
        <div class="message-box success">
            <strong>Success!</strong> ${successMessage}
        </div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div class="message-box error">
            <strong>Error:</strong> ${errorMessage}
        </div>
    </c:if>

    <form action="SendMailServlet" method="post">
        <label>To:</label>
        <input type="email" name="recipient_email" placeholder="Recipient Email" required>

        <label>Subject:</label>
        <input type="text" name="subject" placeholder="Subject" required>

        <label>Message:</label>
        <textarea name="message" placeholder="Type your message..." required></textarea>

        <button type="submit">Send Mail</button>
    </form>
</div>

</body>
</html>