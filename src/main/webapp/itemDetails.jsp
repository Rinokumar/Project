<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.rent.DBConnection" %>
<%
    String userName  = (String) session.getAttribute("userName");
    boolean loggedIn = (userName != null);
    Integer sessionUserId = (Integer) session.getAttribute("userId");

    String itemIdStr = request.getParameter("id");
    String msg       = request.getParameter("msg");

    if (itemIdStr == null || itemIdStr.trim().isEmpty()) {
        response.sendRedirect("viewItems.jsp");
        return;
    }
    int itemId = Integer.parseInt(itemIdStr);

    String itemName = "", category = "", desc = "", ownerName = "", ownerPhone = "";
    double price = 0;
    int availability = 0, ownerId = 0;

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    try {
        conn = DBConnection.getConnection();
        String sql = "SELECT items.*, users.name AS owner_name, users.phone AS owner_phone " +
                     "FROM items JOIN users ON items.owner_id = users.user_id WHERE items.item_id = ?";
        ps = conn.prepareStatement(sql);
        ps.setInt(1, itemId);
        rs = ps.executeQuery();
        if (rs.next()) {
            itemName     = rs.getString("item_name");
            category     = rs.getString("category");
            desc         = rs.getString("description");
            price        = rs.getDouble("price_per_day");
            availability = rs.getInt("availability");
            ownerId      = rs.getInt("owner_id");
            ownerName    = rs.getString("owner_name");
            ownerPhone   = rs.getString("owner_phone");
        }
    } catch (Exception e) {
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception e) {}
        try { if (ps != null) ps.close(); } catch (Exception e) {}
        try { if (conn != null) conn.close(); } catch (Exception e) {}
    }

    boolean isOwner = loggedIn && sessionUserId != null && sessionUserId == ownerId;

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
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= itemName %> — RentAnything</title>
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

    <div class="breadcrumb">
        <a href="index.jsp">Home</a>
        <span class="breadcrumb-sep">›</span>
        <a href="viewItems.jsp">Listings</a>
        <span class="breadcrumb-sep">›</span>
        <span class="breadcrumb-current"><%= itemName %></span>
    </div>

    <% if (msg != null && !msg.isEmpty()) { %>
        <div class="alert alert-success">✅ <%= msg %></div>
    <% } %>

    <div class="detail-layout">

        <div class="detail-main">
            <div class="detail-img-box"><%= catEmoji %></div>

            <div class="detail-category-tag"><%= catEmoji %> <%= category %></div>
            <h1 class="detail-title"><%= itemName %></h1>

            <div class="detail-price-row">
                <div class="detail-price">₹<%= String.format("%.0f", price) %><sub> / day</sub></div>
                <% if (availability == 1) { %>
                    <span class="detail-avail-badge available">Available to Rent</span>
                <% } else { %>
                    <span class="detail-avail-badge unavailable">Currently Unavailable</span>
                <% } %>
            </div>

            <div class="detail-section-label">About this item</div>
            <div class="detail-description">
                <%= desc != null && !desc.isEmpty() ? desc : "No description provided by the owner." %>
            </div>

            <div class="detail-divider"></div>

            <% if (!isOwner) { %>
                <div class="detail-section-label">Listed by</div>
                <div class="owner-box">
                    <div class="owner-avatar"><%= ownerName.substring(0,1).toUpperCase() %></div>
                    <div>
                        <div class="owner-info-name"><%= ownerName %></div>
                        <div class="owner-info-role">Item Owner</div>
                        <div class="owner-info-phone">📞 <%= ownerPhone %></div>
                    </div>
                </div>
            <% } %>

            <% if (isOwner) { %>
                <div class="detail-section-label">Owner Controls</div>
                <div style="display:flex;gap:12px;flex-wrap:wrap;">

                    <% if (availability == 1) { %>
                        <form action="MarkUnavailableServlet" method="post" style="display:inline;">
                            <input type="hidden" name="itemId" value="<%= itemId %>">
                            <button type="submit" class="btn btn-ghost btn-sm">🔒 Mark Unavailable</button>
                        </form>
                    <% } else { %>
                        <form action="MarkAvailableServlet" method="post" style="display:inline;">
                            <input type="hidden" name="itemId" value="<%= itemId %>">
                            <button type="submit" class="btn btn-accent btn-sm">✅ Mark Available</button>
                        </form>
                    <% } %>

                    <form action="DeleteItemServlet" method="post" style="display:inline;"
                          onsubmit="return confirm('Are you sure you want to delete this item?')">
                        <input type="hidden" name="itemId" value="<%= itemId %>">
                        <button type="submit" class="btn btn-danger btn-sm">🗑 Delete Item</button>
                    </form>

                </div>
                <div class="alert alert-info" style="margin-top:16px;">
                    ℹ️ You are the owner of this item. Other users can contact you via your registered phone number.
                </div>
            <% } %>
        </div>

        <div class="detail-sidebar">
            <div class="booking-card">
                <div class="booking-card-price">₹<%= String.format("%.0f", price) %><sub> / day</sub></div>
                <% if (availability == 1) { %>
                    <span class="detail-avail-badge available" style="display:inline-flex;margin-top:6px;">Available</span>
                <% } else { %>
                    <span class="detail-avail-badge unavailable" style="display:inline-flex;margin-top:6px;">Unavailable</span>
                <% } %>

                <div class="booking-card-divider"></div>

                <% if (!isOwner) { %>
                    <div class="detail-section-label">Owner Contact</div>
                    <div class="owner-box" style="margin-bottom:20px;">
                        <div class="owner-avatar"><%= ownerName.substring(0,1).toUpperCase() %></div>
                        <div>
                            <div class="owner-info-name"><%= ownerName %></div>
                            <div class="owner-info-phone">📞 <%= ownerPhone %></div>
                        </div>
                    </div>
                <% } %>

                <% if (!isOwner && loggedIn && availability == 1) { %>
                    <div class="detail-section-label">Request to Rent</div>
                    <form action="RequestRentalServlet" method="post">
                        <input type="hidden" name="itemId" value="<%= itemId %>">
                        <div class="form-group">
                            <label class="form-label" for="startDate">Start Date <span class="req">*</span></label>
                            <input type="date" id="startDate" name="startDate" class="form-control" required>
                        </div>
                        <div class="form-group">
                            <label class="form-label" for="endDate">End Date <span class="req">*</span></label>
                            <input type="date" id="endDate" name="endDate" class="form-control" required>
                        </div>
                        <button type="submit" class="btn btn-primary btn-full" style="margin-top:6px;">
                            Send Rental Request
                        </button>
                    </form>

                <% } else if (!loggedIn) { %>
                    <div class="alert alert-info" style="font-size:0.875rem;">
                        🔐 <a href="login.jsp" style="font-weight:700;color:inherit;">Login</a> to request a rental.
                    </div>
                    <a href="login.jsp" class="btn btn-primary btn-full" style="margin-top:10px;">Login to Rent</a>

                <% } else if (!isOwner && availability == 0) { %>
                    <div class="alert alert-error" style="font-size:0.875rem;">
                        ❌ This item is currently unavailable for rent.
                    </div>

                <% } else if (isOwner) { %>
                    <div class="alert alert-info" style="font-size:0.875rem;">
                        🏷️ This is your listing. Renters will contact you directly.
                    </div>
                <% } %>

                <div class="booking-card-divider"></div>
                <a href="viewItems.jsp" class="btn btn-ghost btn-full btn-sm">← Back to Listings</a>
            </div>
        </div>

    </div>
</div>

<footer class="site-footer">
    <p>© 2025 <strong>RentAnything</strong> — Built with Java Servlets + JSP + MySQL</p>
</footer>

<script>
    const today = new Date().toISOString().split('T')[0];
    const startDate = document.getElementById('startDate');
    const endDate   = document.getElementById('endDate');
    if (startDate) startDate.min = today;
    if (endDate)   endDate.min   = today;
    if (startDate) startDate.addEventListener('change', function() {
        if (endDate) endDate.min = this.value;
    });
</script>

</body>
</html>