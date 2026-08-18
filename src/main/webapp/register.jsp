<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String error   = (String) request.getAttribute("error");
    String success = (String) request.getAttribute("success");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register — RentAnything</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar">
    <div class="navbar-inner">
        <a href="index.jsp" class="navbar-logo">Rent<span>Anything</span></a>
        <div class="navbar-links">
            <a href="login.jsp">Already have an account? <strong>Login</strong></a>
        </div>
    </div>
</nav>

<div class="page-wrap-narrow">
    <div class="auth-card">
        <div class="auth-logo">Rent<span>Anything</span></div>
        <div class="auth-tagline">Join thousands of renters & owners</div>
        <div class="auth-title">Create your account</div>

        <% if (error != null && !error.isEmpty()) { %>
            <div class="alert alert-error">⚠️ <%= error %></div>
        <% } %>
        <% if (success != null && !success.isEmpty()) { %>
            <div class="alert alert-success">✅ <%= success %></div>
        <% } %>

        <form action="RegisterServlet" method="post">
            <div class="form-group">
                <label class="form-label" for="name">Full Name <span class="req">*</span></label>
                <input type="text" id="name" name="name" class="form-control"
                       placeholder="Your full name" required autocomplete="name">
            </div>
            <div class="form-group">
                <label class="form-label" for="email">Email Address <span class="req">*</span></label>
                <input type="email" id="email" name="email" class="form-control"
                       placeholder="you@example.com" required autocomplete="email">
            </div>
            <div class="form-group">
                <label class="form-label" for="phone">Phone Number <span class="req">*</span></label>
                <input type="text" id="phone" name="phone" class="form-control"
                       placeholder="+91 98765 43210" required autocomplete="tel">
                <div class="form-hint">Renters will use this to contact you about your listings.</div>
            </div>
            <div class="form-group">
                <label class="form-label" for="password">Password <span class="req">*</span></label>
                <input type="password" id="password" name="password" class="form-control"
                       placeholder="Create a strong password" required autocomplete="new-password" minlength="6">
                <div class="form-hint">Minimum 6 characters.</div>
            </div>
            <button type="submit" class="btn btn-primary btn-full btn-lg" style="margin-top:8px;">
                Create Account →
            </button>
        </form>

        <div class="auth-footer">
            Already have an account? <a href="login.jsp">Sign in</a>
        </div>
    </div>
</div>

<footer class="site-footer">
    <p>© 2025 <strong>RentAnything</strong></p>
</footer>
</body>
</html>