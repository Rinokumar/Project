package com.rent;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/LoginServlet")
public class Login extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email    = request.getParameter("email");
        String password = request.getParameter("password");

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();

            ps = conn.prepareStatement(
                "SELECT * FROM users WHERE email = ? AND password = ?");
            ps.setString(1, email.trim());
            ps.setString(2, password.trim());
            rs = ps.executeQuery();

            if (rs.next()) {

                // ✅ THIS IS WHAT WAS MISSING — set the session!
                HttpSession session = request.getSession();
                session.setAttribute("userId",   rs.getInt("user_id"));
                session.setAttribute("userName", rs.getString("name"));
                session.setAttribute("phone",    rs.getString("phone"));

                // Now redirect to dashboard
                response.sendRedirect("dashboard.jsp");

            } else {
                // Send error back to login page
                request.setAttribute("error", "Invalid email or password. Please try again.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }

        } catch (Exception e) {
            request.setAttribute("error", "Server error: " + e.getMessage());
            request.getRequestDispatcher("login.jsp").forward(request, response);

        } finally {
            try { if (rs   != null) rs.close();   } catch (Exception e) {}
            try { if (ps   != null) ps.close();   } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}