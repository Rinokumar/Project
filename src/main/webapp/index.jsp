<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String userName = (String) session.getAttribute("userName");
    boolean loggedIn = (userName != null);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>RentAnything — Rent Anything, Anytime</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar">
    <div class="navbar-inner">
        <a href="index.jsp" class="navbar-logo">Rent<span>Anything</span></a>
        <div class="navbar-links">
            <a href="viewItems.jsp">Browse Items</a>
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
            <span>Hi, <%= userName.split(" ")[0] %></span>
        </div>
        <% } %>
    </div>
</nav>

<section class="hero">
    <div class="hero-content">
        <div class="hero-badge">🏠 The Peer-to-Peer Rental Platform</div>
        <h1>Rent <em>Anything</em><br>from Anyone</h1>
        <p>From power tools to party equipment — borrow what you need, earn from what you own.</p>
        <div class="hero-actions">
            <a href="viewItems.jsp" class="btn btn-primary btn-lg">Browse Listings</a>
            <% if (loggedIn) { %>
                <a href="addItem.jsp" class="btn btn-outline btn-lg" style="color:#fff;border-color:rgba(255,255,255,0.35);">List Your Item</a>
            <% } else { %>
                <a href="register.jsp" class="btn btn-outline btn-lg" style="color:#fff;border-color:rgba(255,255,255,0.35);">Start for Free</a>
            <% } %>
        </div>
    </div>
</section>

<div class="page-wrap">
    <div class="category-bar">
        <div class="cat-pill active"><span class="cat-icon">🔥</span> All Items</div>
        <div class="cat-pill"><span class="cat-icon">🔧</span> Tools</div>
        <div class="cat-pill"><span class="cat-icon">📷</span> Electronics</div>
        <div class="cat-pill"><span class="cat-icon">🚗</span> Vehicles</div>
        <div class="cat-pill"><span class="cat-icon">🏕️</span> Outdoors</div>
        <div class="cat-pill"><span class="cat-icon">🎉</span> Events</div>
        <div class="cat-pill"><span class="cat-icon">🏡</span> Furniture</div>
        <div class="cat-pill"><span class="cat-icon">📚</span> Books</div>
        <div class="cat-pill"><span class="cat-icon">👗</span> Clothing</div>
    </div>

    <div class="section-header" style="margin-top:12px;">
        <div>
            <div class="section-title">How RentAnything Works</div>
            <div class="section-subtitle">Simple steps to start renting or earning</div>
        </div>
    </div>

    <div class="stats-row" style="margin-bottom:48px;">
        <div class="stat-card">
            <div class="stat-icon">📝</div>
            <div class="stat-value">1</div>
            <div class="stat-label">Create a free account</div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">📸</div>
            <div class="stat-value">2</div>
            <div class="stat-label">List your item or browse</div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">💬</div>
            <div class="stat-value">3</div>
            <div class="stat-label">Contact the owner</div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">🤝</div>
            <div class="stat-value">4</div>
            <div class="stat-label">Rent and enjoy!</div>
        </div>
    </div>

    <div class="section-header">
        <div>
            <div class="section-title">Latest Listings</div>
            <div class="section-subtitle">Fresh items available to rent near you</div>
        </div>
        <a href="viewItems.jsp" class="section-link">View all →</a>
    </div>

    <div class="alert alert-info" style="max-width:600px;">
        🔍 <strong>Browse all available rental items.</strong>
        <a href="viewItems.jsp" style="color:inherit;font-weight:700;margin-left:6px;">See full listings →</a>
    </div>
</div>

<footer class="site-footer">
    <p>© 2025 <strong>RentAnything</strong> — Built with Java Servlets + JSP + MySQL</p>
</footer>

</body>
</html>