<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.rent.DBConnection" %>
<%
    String userName = (String) session.getAttribute("userName");
    boolean loggedIn = (userName != null);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Browse Listings — RentAnything</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar">
    <div class="navbar-inner">
        <a href="index.jsp" class="navbar-logo">Rent<span>Anything</span></a>
        <div class="navbar-links">
            <a href="viewItems.jsp">Browse</a>
            <% if (loggedIn) { %>
                <a href="addItem.jsp">+ List Item</a>
                <a href="dashboard.jsp">Dashboard</a>
                <a href="LogoutServlet" class="btn-nav-primary">Logout</a>
            <% } else { %>
                <a href="login.jsp">Login</a>
                <a href="register.jsp" class="btn-nav-primary">Get Started</a>
            <% } %>
        </div>
        <% if (loggedIn) { %>
        <div class="navbar-user">
            <div class="navbar-avatar"><%= userName.substring(0,1).toUpperCase() %></div>
            <span><%= userName.split(" ")[0] %></span>
        </div>
        <% } %>
    </div>
</nav>

<div class="page-wrap">

    <div class="section-header">
        <div>
            <div class="section-title">Browse All Listings</div>
            <div class="section-subtitle">Find the perfect item to rent today</div>
        </div>
        <% if (loggedIn) { %>
            <a href="addItem.jsp" class="btn btn-primary btn-sm">+ Add Your Item</a>
        <% } else { %>
            <a href="login.jsp" class="btn btn-outline btn-sm">Login to List</a>
        <% } %>
    </div>

    <div class="category-bar">
        <div class="cat-pill active"><span class="cat-icon">🔥</span> All</div>
        <div class="cat-pill"><span class="cat-icon">🔧</span> Tools</div>
        <div class="cat-pill"><span class="cat-icon">📷</span> Electronics</div>
        <div class="cat-pill"><span class="cat-icon">🚗</span> Vehicles</div>
        <div class="cat-pill"><span class="cat-icon">🏕️</span> Outdoors</div>
        <div class="cat-pill"><span class="cat-icon">🎉</span> Events</div>
        <div class="cat-pill"><span class="cat-icon">🏡</span> Furniture</div>
        <div class="cat-pill"><span class="cat-icon">📚</span> Books</div>
    </div>

    <div class="items-grid">
<%
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    int itemCount = 0;
    try {
        conn = DBConnection.getConnection();
        String sql = "SELECT items.*, users.name AS owner_name FROM items " +
                     "JOIN users ON items.owner_id = users.user_id " +
                     "ORDER BY items.created_at DESC";
        ps = conn.prepareStatement(sql);
        rs = ps.executeQuery();
        while (rs.next()) {
            itemCount++;
            int itemId       = rs.getInt("item_id");
            String itemName  = rs.getString("item_name");
            String category  = rs.getString("category");
            String desc      = rs.getString("description");
            double price     = rs.getDouble("price_per_day");
            int avail        = rs.getInt("availability");
            String ownerName = rs.getString("owner_name");

            String catEmoji = "📦";
            if (category != null) {
                String cat = category.toLowerCase();
                if (cat.contains("tool")) catEmoji = "🔧";
                else if (cat.contains("electronic") || cat.contains("camera") || cat.contains("phone")) catEmoji = "📷";
                else if (cat.contains("vehicle") || cat.contains("car") || cat.contains("bike")) catEmoji = "🚗";
                else if (cat.contains("outdoor") || cat.contains("camping") || cat.contains("sport")) catEmoji = "🏕️";
                else if (cat.contains("event") || cat.contains("party")) catEmoji = "🎉";
                else if (cat.contains("furniture") || cat.contains("home")) catEmoji = "🏡";
                else if (cat.contains("book") || cat.contains("study")) catEmoji = "📚";
                else if (cat.contains("cloth") || cat.contains("wear")) catEmoji = "👗";
            }
%>
        <div class="item-card" onclick="window.location='itemDetails.jsp?id=<%= itemId %>'">
            <div class="item-card-img">
                <div class="item-card-img-placeholder">
                    <%= catEmoji %>
                    <small><%= category != null ? category : "General" %></small>
                </div>
                <% if (avail == 1) { %>
                    <span class="item-card-badge">Available</span>
                <% } else { %>
                    <span class="item-card-badge unavailable">Unavailable</span>
                <% } %>
                <div class="item-card-wishlist">🤍</div>
            </div>
            <div class="item-card-body">
                <div class="item-card-cat"><%= category != null ? category : "General" %></div>
                <div class="item-card-name"><%= itemName %></div>
                <div class="item-card-desc"><%= desc != null ? desc : "No description provided." %></div>
                <div class="item-card-footer">
                    <div class="item-card-price">
                        ₹<%= String.format("%.0f", price) %>
                        <span>/ day</span>
                    </div>
                    <a href="itemDetails.jsp?id=<%= itemId %>" class="item-card-action"
                       onclick="event.stopPropagation()">View →</a>
                </div>
            </div>
        </div>
<% } } catch (Exception e) { %>
        <div class="alert alert-error" style="grid-column:1/-1;">
            ⚠️ Error loading items: <%= e.getMessage() %>
        </div>
<% } finally {
    try { if (rs != null) rs.close(); } catch (Exception e) {}
    try { if (ps != null) ps.close(); } catch (Exception e) {}
    try { if (conn != null) conn.close(); } catch (Exception e) {}
} %>

<% if (itemCount == 0) { %>
        <div class="empty-state">
            <div class="empty-icon">🛒</div>
            <h3>No listings yet</h3>
            <p>Be the first to list an item on RentAnything!</p>
            <% if (loggedIn) { %>
                <a href="addItem.jsp" class="btn btn-primary">List Your First Item</a>
            <% } else { %>
                <a href="register.jsp" class="btn btn-primary">Get Started Free</a>
            <% } %>
        </div>
<% } %>
    </div>
</div>

<footer class="site-footer">
    <p>© 2025 <strong>RentAnything</strong> — Built with Java Servlets + JSP + MySQL</p>
</footer>
</body>
</html>