package com.company.mailer;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID; // Make sure UUID is imported
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/inbox")
public class InboxServlet extends HttpServlet {

    private static final String URL = "jdbc:postgresql://localhost:5432/postgres";
    private static final String USER = "postgres";
    private static final String PASS = "12345";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        String currentUserEmail = (session != null) ? (String) session.getAttribute("user") : null;

        if (currentUserEmail == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Mail> mailList = new ArrayList<>();
        
        try (Connection conn = DriverManager.getConnection(URL, USER, PASS)) {
            
            // 1. FIXED: The SQL query now includes the 'id' column.
            String sql = "SELECT id, sender, subject, message, sent_time FROM mail_history WHERE recipient_email = ? ORDER BY sent_time DESC";
            
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, currentUserEmail);
                
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        Mail mail = new Mail();

                        // 2. FIXED: The ID is now retrieved and set in the Mail object.
                        mail.setId(rs.getObject("id", UUID.class));
                        
                        mail.setSender(rs.getString("sender"));
                        mail.setSubject(rs.getString("subject"));
                        mail.setSent_time(rs.getTimestamp("sent_time"));
                        
                        String fullMessage = rs.getString("message");
                        String snippet = (fullMessage.length() > 60) ? fullMessage.substring(0, 60) + "..." : fullMessage;
                        mail.setSnippet(snippet);
                        
                        mailList.add(mail);
                    }
                }
            }
        } catch (SQLException e) {
            throw new ServletException("Database error retrieving inbox", e);
        }

        request.setAttribute("mails", mailList);
        RequestDispatcher rd = request.getRequestDispatcher("inbox.jsp");
        rd.forward(request, response);
    }
}