<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login — RentAnything</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar">
    <div class="navbar-inner">
        <a href="index.jsp" class="navbar-logo">Rent<span>Anything</span></a>
        <div class="navbar-links">
            <a href="register.jsp" class="btn-nav-primary">Create Account</a>
        </div>
    </div>
</nav>

<div class="page-wrap-narrow">
    <div class="auth-card">
        <div class="auth-logo">Rent<span>Anything</span></div>
        <div class="auth-tagline">The peer-to-peer rental marketplace</div>
        <div class="auth-title">Welcome back</div>

        <% if (error != null && !error.isEmpty()) { %>
            <div class="alert alert-error">⚠️ <%= error %></div>
        <% } %>

        <form action="LoginServlet" method="post">
            <div class="form-group">
                <label class="form-label" for="email">Email Address <span class="req">*</span></label>
                <input type="email" id="email" name="email" class="form-control"
                       placeholder="you@example.com" required autocomplete="email">
            </div>
            <div class="form-group">
                <label class="form-label" for="password">Password <span class="req">*</span></label>
                <input type="password" id="password" name="password" class="form-control"
                       placeholder="Enter your password" required autocomplete="current-password">
            </div>
            <button type="submit" class="btn btn-primary btn-full btn-lg" style="margin-top:8px;">
                Sign In →
            </button>
        </form>

        <div class="auth-footer">
            Don't have an account? <a href="register.jsp">Create one free</a>
        </div>
    </div>
</div>

<footer class="site-footer">
    <p>© 2025 <strong>RentAnything</strong></p>
</footer>
</body>
</html>