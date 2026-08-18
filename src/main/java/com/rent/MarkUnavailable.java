package com.rent;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/MarkUnavailableServlet")
public class MarkUnavailable extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check session
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String itemIdStr = request.getParameter("itemId");

        if (itemIdStr == null || itemIdStr.trim().isEmpty()) {
            response.sendRedirect("dashboard.jsp");
            return;
        }

        int itemId = Integer.parseInt(itemIdStr.trim());

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = DBConnection.getConnection();

            // ✅ Only allow owner to mark unavailable
            String sql = "UPDATE items SET availability = 0 " +
                         "WHERE item_id = ? AND owner_id = ?";

            ps = conn.prepareStatement(sql);
            ps.setInt(1, itemId);
            ps.setInt(2, userId);
            ps.executeUpdate();

            // Redirect back to dashboard
            response.sendRedirect("dashboard.jsp");

        } catch (Exception e) {
            response.sendRedirect("dashboard.jsp");

        } finally {
            try { if (ps   != null) ps.close();   } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}