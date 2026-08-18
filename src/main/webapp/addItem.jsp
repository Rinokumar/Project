<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String userName = (String) session.getAttribute("userName");
    if (userName == null) { response.sendRedirect("login.jsp"); return; }
    String error   = (String) request.getAttribute("error");
    String success = (String) request.getAttribute("success");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>List an Item — RentAnything</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar">
    <div class="navbar-inner">
        <a href="index.jsp" class="navbar-logo">Rent<span>Anything</span></a>
        <div class="navbar-links">
            <a href="viewItems.jsp">Browse</a>
            <a href="dashboard.jsp">Dashboard</a>
            <a href="LogoutServlet" class="btn-nav-primary">Logout</a>
        </div>
        <div class="navbar-user">
            <div class="navbar-avatar"><%= userName.substring(0,1).toUpperCase() %></div>
            <span><%= userName.split(" ")[0] %></span>
        </div>
    </div>
</nav>

<div class="page-wrap">
    <div class="breadcrumb">
        <a href="index.jsp">Home</a>
        <span class="breadcrumb-sep">›</span>
        <a href="dashboard.jsp">Dashboard</a>
        <span class="breadcrumb-sep">›</span>
        <span class="breadcrumb-current">List an Item</span>
    </div>

    <div class="section-header">
        <div>
            <div class="section-title">List Your Item</div>
            <div class="section-subtitle">Fill in the details to start earning from your item</div>
        </div>
    </div>

    <% if (error != null && !error.isEmpty()) { %>
        <div class="alert alert-error">⚠️ <%= error %></div>
    <% } %>
    <% if (success != null && !success.isEmpty()) { %>
        <div class="alert alert-success">✅ <%= success %></div>
    <% } %>

    <div class="add-item-layout">
        <div class="form-card">
            <div class="form-card-title">📋 Item Details</div>
            <form action="AddItemServlet" method="post">

                <div class="form-section-title">Basic Information</div>

                <div class="form-group">
                    <label class="form-label" for="itemName">Item Name <span class="req">*</span></label>
                    <input type="text" id="itemName" name="itemName" class="form-control"
                           placeholder="e.g. Canon EOS 600D DSLR Camera" required>
                    <div class="form-hint">Be specific — good names get more interest.</div>
                </div>

                <div class="form-group">
                    <label class="form-label" for="category">Category <span class="req">*</span></label>
                    <select id="category" name="category" class="form-control" required>
                        <option value="" disabled selected>Choose a category…</option>
                        <option value="Tools">🔧 Tools & Hardware</option>
                        <option value="Electronics">📷 Electronics & Gadgets</option>
                        <option value="Vehicles">🚗 Vehicles</option>
                        <option value="Outdoors">🏕️ Outdoors & Sports</option>
                        <option value="Events">🎉 Events & Party</option>
                        <option value="Furniture">🏡 Furniture & Home</option>
                        <option value="Books">📚 Books & Education</option>
                        <option value="Clothing">👗 Clothing & Accessories</option>
                        <option value="Other">📦 Other</option>
                    </select>
                </div>

                <div class="form-group">
                    <label class="form-label" for="description">Description <span class="req">*</span></label>
                    <textarea id="description" name="description" class="form-control"
                              placeholder="Describe your item — condition, features, what's included, pickup location, etc."
                              rows="5" required></textarea>
                </div>

                <div class="form-section-title">Pricing</div>

                <div class="form-group">
                    <label class="form-label" for="pricePerDay">Price Per Day (₹) <span class="req">*</span></label>
                    <input type="number" id="pricePerDay" name="pricePerDay" class="form-control"
                           placeholder="e.g. 500" min="1" step="0.01" required>
                    <div class="form-hint">Set a fair daily rental price. You can always change it later.</div>
                </div>

                <button type="submit" class="btn btn-primary btn-lg btn-full" style="margin-top:12px;">
                    🚀 Publish Listing
                </button>
            </form>
        </div>

        <div class="add-item-sidebar">
            <div class="tip-card">
                <div class="tip-card-title">💡 Tips for a great listing</div>
                <ul>
                    <li>Use a clear, specific item name</li>
                    <li>Describe the condition honestly</li>
                    <li>Mention what's included</li>
                    <li>State pickup/dropoff location</li>
                    <li>Price competitively for more requests</li>
                </ul>
            </div>

            <div class="form-card" style="margin-top:16px;">
                <div class="form-card-title" style="font-size:1rem;margin-bottom:14px;">📊 Listing as</div>
                <div class="owner-box" style="margin-bottom:0;border:none;background:transparent;padding:0;">
                    <div class="owner-avatar"><%= userName.substring(0,1).toUpperCase() %></div>
                    <div>
                        <div class="owner-info-name"><%= userName %></div>
                        <div class="owner-info-role">Your contact info will be shown to renters</div>
                    </div>
                </div>
            </div>

            <div class="alert alert-info" style="margin-top:16px;">
                🔒 Only you can delete or modify your listings.
            </div>
        </div>
    </div>
</div>

<footer class="site-footer">
    <p>© 2025 <strong>RentAnything</strong> — Built with Java Servlets + JSP + MySQL</p>
</footer>
</body>
</html>