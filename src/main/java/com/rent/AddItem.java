package com.rent;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AddItemServlet")
public class AddItem extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get session
        HttpSession session = request.getSession();
        Integer ownerId = (Integer) session.getAttribute("userId");

        // If not logged in, send to login
        if (ownerId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Get form fields
        String itemName    = request.getParameter("itemName");
        String category    = request.getParameter("category");
        String description = request.getParameter("description");
        String priceStr    = request.getParameter("pricePerDay");

        // Basic validation
        if (itemName == null || itemName.trim().isEmpty() ||
            category == null || category.trim().isEmpty() ||
            priceStr == null || priceStr.trim().isEmpty()) {

            request.setAttribute("error", "Please fill in all required fields.");
            request.getRequestDispatcher("addItem.jsp").forward(request, response);
            return;
        }

        double price = 0;
        try {
            price = Double.parseDouble(priceStr.trim());
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Please enter a valid price.");
            request.getRequestDispatcher("addItem.jsp").forward(request, response);
            return;
        }

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = DBConnection.getConnection();

            String sql = "INSERT INTO items (owner_id, item_name, category, description, price_per_day, availability) " +
                         "VALUES (?, ?, ?, ?, ?, 1)";

            ps = conn.prepareStatement(sql);
            ps.setInt(1, ownerId);
            ps.setString(2, itemName.trim());
            ps.setString(3, category.trim());
            ps.setString(4, description != null ? description.trim() : "");
            ps.setDouble(5, price);

            ps.executeUpdate();

            // ✅ Redirect to dashboard after success
            response.sendRedirect("dashboard.jsp");

        } catch (Exception e) {
            request.setAttribute("error", "Error saving item: " + e.getMessage());
            request.getRequestDispatcher("addItem.jsp").forward(request, response);

        } finally {
            try { if (ps   != null) ps.close();   } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}