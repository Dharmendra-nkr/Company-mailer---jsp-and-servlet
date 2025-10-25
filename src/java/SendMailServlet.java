package com.company.mailer;

import java.io.IOException;
import java.sql.*;
import java.time.LocalDateTime;
import java.util.UUID;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/SendMailServlet")
public class SendMailServlet extends HttpServlet {

    private static final String URL = "jdbc:postgresql://localhost:5432/postgres";
    private static final String USER = "postgres";
    private static final String PASS = "12345";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        String recipient = request.getParameter("recipient_email");
        String subject = request.getParameter("subject");
        String message = request.getParameter("message");

        HttpSession session = request.getSession(false);
        String sender = (session != null) ? (String) session.getAttribute("user") : null;

        if (sender == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try (Connection conn = DriverManager.getConnection(URL, USER, PASS)) {
            // **FIXED: Table name changed to mail_history**
            String sql = "INSERT INTO mail_history (id, recipient_email, subject, message, sent_time, sender) VALUES (?, ?, ?, ?, ?, ?)";
            
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setObject(1, UUID.randomUUID());
                ps.setString(2, recipient);
                ps.setString(3, subject);
                ps.setString(4, message);
                ps.setTimestamp(5, Timestamp.valueOf(LocalDateTime.now()));
                ps.setString(6, sender);

                ps.executeUpdate();
                request.setAttribute("successMessage", "Mail recorded and sent successfully!");
            }
        } catch (SQLException e) {
            e.printStackTrace(); // This prints the detailed error to your NetBeans Output window
            request.setAttribute("errorMessage", "Database Error: " + e.getMessage());
        }

        RequestDispatcher rd = request.getRequestDispatcher("sendmail.jsp");
        rd.forward(request, response);
    }
}