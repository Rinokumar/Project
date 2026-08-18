<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.rent.DBConnection" %>
<%
    String userName = (String) session.getAttribute("userName");
    Integer userId  = (Integer) session.getAttribute("userId");
    if (userName == null || userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String msg = (String) request.getAttribute("msg");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard — RentAnything</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar">
    <div class="navbar-inner">
        <a href="index.jsp" class="navbar-logo">Rent<span>Anything</span></a>
        <div class="navbar-links">
            <a href="viewItems.jsp">Browse</a>
            <a href="addItem.jsp">+ List Item</a>
            <a href="LogoutServlet" class="btn-nav-primary">Logout</a>
        </div>
        <div class="navbar-user">
            <div class="navbar-avatar"><%= userName.substring(0,1).toUpperCase() %></div>
            <span><%= userName.split(" ")[0] %></span>
        </div>
    </div>
</nav>

<div class="page-wrap">

    <div class="section-header">
        <div>
            <div class="section-title">My Dashboard</div>
            <div class="section-subtitle">Welcome back, <%= userName.split(" ")[0] %>! Manage your listings here.</div>
        </div>
        <a href="addItem.jsp" class="btn btn-primary btn-sm">+ New Listing</a>
    </div>

    <% if (msg != null && !msg.isEmpty()) { %>
        <div class="alert alert-success">✅ <%= msg %></div>
    <% } %>

<%
    int totalItems = 0, availableItems = 0, totalRequests = 0;
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    try {
        conn = DBConnection.getConnection();

        ps = conn.prepareStatement("SELECT COUNT(*) FROM items WHERE owner_id = ?");
        ps.setInt(1, userId); rs = ps.executeQuery();
        if (rs.next()) totalItems = rs.getInt(1);
        rs.close(); ps.close();

        ps = conn.prepareStatement("SELECT COUNT(*) FROM items WHERE owner_id = ? AND availability = 1");
        ps.setInt(1, userId); rs = ps.executeQuery();
        if (rs.next()) availableItems = rs.getInt(1);
        rs.close(); ps.close();

        ps = conn.prepareStatement(
            "SELECT COUNT(*) FROM rentals r JOIN items i ON r.item_id = i.item_id WHERE i.owner_id = ?");
        ps.setInt(1, userId); rs = ps.executeQuery();
        if (rs.next()) totalRequests = rs.getInt(1);
        rs.close(); ps.close();

    } catch (Exception e) {
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception e) {}
        try { if (ps != null) ps.close(); } catch (Exception e) {}
        try { if (conn != null) conn.close(); } catch (Exception e) {}
    }
%>

    <div class="stats-row">
        <div class="stat-card">
            <div class="stat-icon">📦</div>
            <div class="stat-value"><%= totalItems %></div>
            <div class="stat-label">Total Listings</div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">✅</div>
            <div class="stat-value"><%= availableItems %></div>
            <div class="stat-label">Available Now</div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">🔒</div>
            <div class="stat-value"><%= totalItems - availableItems %></div>
            <div class="stat-label">Marked Unavailable</div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">📩</div>
            <div class="stat-value"><%= totalRequests %></div>
            <div class="stat-label">Rental Requests</div>
        </div>
    </div>

    <div class="section-header" style="margin-top:8px;">
        <div><div class="section-title" style="font-size:1.3rem;">My Listings</div></div>
        <a href="addItem.jsp" class="section-link">+ Add New</a>
    </div>

    <div class="my-items-list">
<%
    conn = null; ps = null; rs = null;
    int listCount = 0;
    try {
        conn = DBConnection.getConnection();
        ps = conn.prepareStatement("SELECT * FROM items WHERE owner_id = ? ORDER BY created_at DESC");
        ps.setInt(1, userId);
        rs = ps.executeQuery();
        while (rs.next()) {
            listCount++;
            int itemId   = rs.getInt("item_id");
            String name  = rs.getString("item_name");
            String cat   = rs.getString("category");
            double price = rs.getDouble("price_per_day");
            int avail    = rs.getInt("availability");

            String catEmoji = "📦";
            if (cat != null) {
                String c = cat.toLowerCase();
                if (c.contains("tool"))        catEmoji = "🔧";
                else if (c.contains("electr") || c.contains("camera")) catEmoji = "📷";
                else if (c.contains("vehicl") || c.contains("car"))    catEmoji = "🚗";
                else if (c.contains("outdoor")|| c.contains("sport"))  catEmoji = "🏕️";
                else if (c.contains("event")  || c.contains("party"))  catEmoji = "🎉";
                else if (c.contains("furni")  || c.contains("home"))   catEmoji = "🏡";
                else if (c.contains("book"))   catEmoji = "📚";
                else if (c.contains("cloth"))  catEmoji = "👗";
            }
%>
        <div class="my-item-row">
            <div class="my-item-thumb"><%= catEmoji %></div>
            <div class="my-item-info">
                <div class="my-item-name"><%= name %></div>
                <div class="my-item-meta">
                    <span><%= cat %></span>
                    <span>·</span>
                    <span>₹<%= String.format("%.0f", price) %>/day</span>
                    <span class="my-item-status <%= avail == 1 ? "available" : "unavailable" %>">
                        <%= avail == 1 ? "● Available" : "● Unavailable" %>
                    </span>
                </div>
            </div>
            <div class="my-item-actions">
                <a href="itemDetails.jsp?id=<%= itemId %>" class="btn btn-ghost btn-sm">View</a>

                <% if (avail == 1) { %>
                    <form action="MarkUnavailableServlet" method="post" style="display:inline;">
                        <input type="hidden" name="itemId" value="<%= itemId %>">
                        <button type="submit" class="btn btn-ghost btn-sm">🔒 Hide</button>
                    </form>
                <% } else { %>
                    <form action="MarkAvailableServlet" method="post" style="display:inline;">
                        <input type="hidden" name="itemId" value="<%= itemId %>">
                        <button type="submit" class="btn btn-accent btn-sm">✅ Make Available</button>
                    </form>
                <% } %>

                <form action="DeleteItemServlet" method="post" style="display:inline;"
                      onsubmit="return confirm('Delete this item?')">
                    <input type="hidden" name="itemId" value="<%= itemId %>">
                    <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                </form>
            </div>
        </div>
<% } } catch (Exception e) { %>
        <div class="alert alert-error">⚠️ Error: <%= e.getMessage() %></div>
<% } finally {
    try { if (rs != null) rs.close(); } catch (Exception e) {}
    try { if (ps != null) ps.close(); } catch (Exception e) {}
    try { if (conn != null) conn.close(); } catch (Exception e) {}
} %>

<% if (listCount == 0) { %>
        <div class="empty-state" style="border:1.5px dashed var(--border);border-radius:var(--radius-lg);">
            <div class="empty-icon">📭</div>
            <h3>No listings yet</h3>
            <p>You haven't listed anything for rent yet. Start earning from your unused items!</p>
            <a href="addItem.jsp" class="btn btn-primary">List Your First Item</a>
        </div>
<% } %>
    </div>

</div>

<footer class="site-footer">
    <p>© 2025 <strong>RentAnything</strong> — Built with Java Servlets + JSP + MySQL</p>
</footer>

</body>
</html>