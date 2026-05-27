<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Account Settings | AGRI TRADE</title>
            <link rel="stylesheet" href="css/dashboard.css">
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
            <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap"
                rel="stylesheet">
        </head>

        <body>
            <aside class="sidebar">
                <div class="logo">
                    <i class="fas fa-seedling"></i> <span>AGRITRADE</span>
                </div>
                <nav>
                    <c:choose>
                        <c:when test="${user.role == 'FARMER'}">
                            <a href="farmer_dashboard"><i class="fas fa-chart-line"></i> <span>Dashboard</span></a>
                            <a href="add_crop"><i class="fas fa-plus-circle"></i> <span>Add Crop Listing</span></a>
                            <a href="view_orders"><i class="fas fa-receipt"></i> <span>Manage Orders</span></a>
                        </c:when>
                        <c:otherwise>
                            <a href="buyer_dashboard"><i class="fas fa-search"></i> <span>Browse Market</span></a>
                            <a href="my_orders"><i class="fas fa-shopping-cart"></i> <span>My Orders</span></a>
                        </c:otherwise>
                    </c:choose>
                    <a href="profile" class="active"><i class="fas fa-user-circle"></i> <span>Account
                            Settings</span></a>
                    <a href="logout"
                        style="margin-top: auto; border-top: 1px solid rgba(255,255,255,0.1); padding-top: 2rem;">
                        <i class="fas fa-sign-out-alt"></i> <span>Logout</span>
                    </a>
                </nav>
            </aside>

            <main class="main-content">
                <header style="max-width: 700px; margin: 0 auto 3.5rem auto;">
                    <div>
                        <p style="color: #777; font-weight: 500;">Settings</p>
                        <h1>My Profile</h1>
                    </div>
                    <div class="user-profile">
                        <div class="avatar"
                            style="background: linear-gradient(135deg, ${user.role == 'FARMER' ? '#2ECC71, #27AE60' : '#F2994A, #F2C94C'});">
                            ${user.username.substring(0,1).toUpperCase()}</div>
                        <div style="display: flex; flex-direction: column;">
                            <span style="font-weight: 700; font-size: 0.9rem;">${user.username}</span>
                            <span style="font-size: 0.75rem; color: #888;">${user.role} Account</span>
                        </div>
                    </div>
                </header>

                <c:if test="${not empty param.msg}">
                    <div class="alert alert-success" style="max-width: 700px; margin: 0 auto 2rem auto;">
                        <i class="fas fa-check-circle"></i>
                        <span>Profile updated successfully!</span>
                    </div>
                </c:if>
                <c:if test="${not empty param.error}">
                    <div class="alert alert-error" style="max-width: 700px; margin: 0 auto 2rem auto;">
                        <i class="fas fa-exclamation-circle"></i>
                        <span>Failed to update profile. Please try again.</span>
                    </div>
                </c:if>

                <section style="max-width: 700px; margin: 0 auto;">
                    <div class="data-section">
                        <div class="section-header">
                            <h2>Personal Information</h2>
                            <span
                                class="badge ${user.role == 'FARMER' ? 'badge-success' : 'badge-warning'}">${user.role}</span>
                        </div>

                        <form action="profile" method="POST">
                            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem;">
                                <div class="form-group">
                                    <label
                                        style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem;">Username</label>
                                    <input type="text" value="${profile.username}" disabled
                                        style="background: #f5f5f5; color: #999;">
                                    <small style="color: #bbb; font-size: 0.7rem;">Username cannot be changed</small>
                                </div>
                                <div class="form-group">
                                    <label
                                        style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem;">Email
                                        Address</label>
                                    <input type="email" name="email" value="${profile.email}" required>
                                </div>
                            </div>

                            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem; margin-top: 1rem;">
                                <div class="form-group">
                                    <label
                                        style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem;">Contact
                                        Number</label>
                                    <input type="tel" name="contact" value="${profile.contact}"
                                        placeholder="+91 XXXXX XXXXX" required>
                                </div>
                                <div class="form-group">
                                    <label
                                        style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem;">Location
                                        (City/State)</label>
                                    <input type="text" name="location" value="${profile.location}"
                                        placeholder="City, State" required>
                                </div>
                            </div>

                            <c:if test="${user.role == 'FARMER'}">
                                <div class="form-group" style="margin-top: 1rem;">
                                    <label
                                        style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem;">Farm
                                        Details</label>
                                    <textarea name="farmDetails" rows="4"
                                        placeholder="Mention crop varieties and area..."
                                        style="width:100%; padding:1rem; border-radius:12px; border:1px solid #eee; background:#f9f9f9; outline:none; font-family:inherit;">${profile.farmDetails}</textarea>
                                </div>
                            </c:if>

                            <div style="margin-top: 2.5rem; border-top: 1px solid #f0f0f0; padding-top: 2rem;">
                                <button type="submit" class="btn-dash btn-dash-primary" style="padding: 1.2rem 3rem;">
                                    <i class="fas fa-save"></i> Synchronize Changes
                                </button>
                            </div>
                        </form>
                    </div>
                </section>
            </main>
        </body>

        </html>