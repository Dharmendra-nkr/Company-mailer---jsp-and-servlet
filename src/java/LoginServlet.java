package com.company.mailer;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;


@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private static final String URL = "jdbc:postgresql://localhost:5432/postgres";
    private static final String USER = "postgres";   // your pg username
    private static final String PASS = "12345"; // your pg password

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String email = request.getParameter("email").trim();
        String password = request.getParameter("password");

        boolean validUser = false;

        try {
            Class.forName("org.postgresql.Driver");
            try (Connection conn = DriverManager.getConnection(URL, USER, PASS)) {
                String sql = "SELECT * FROM employees WHERE email = ? AND password = ?";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setString(1, email);
                ps.setString(2, password);

                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    validUser = true;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        if (validUser) {
            HttpSession session = request.getSession();
            session.setAttribute("user", email);
            response.sendRedirect("home.jsp");
        } else {
            request.setAttribute("error", "true");
            RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
            rd.forward(request, response);
        }
    }
}
