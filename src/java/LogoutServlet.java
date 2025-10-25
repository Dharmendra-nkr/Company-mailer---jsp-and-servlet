package com.company.mailer;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Get the current session, but don't create a new one if it doesn't exist.
        HttpSession session = request.getSession(false);
        
        // 2. If a session exists, invalidate it to log the user out.
        if (session != null) {
            session.invalidate();
        }
        
        // 3. Redirect the user back to the login page.
        response.sendRedirect("login.jsp");
    }

    // It's good practice to handle GET requests as well, in case a link is ever used.
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}