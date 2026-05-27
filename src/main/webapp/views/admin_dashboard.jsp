<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | AGRI TRADE</title>
    <link rel="stylesheet" href="css/dashboard.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        .btn-action {
            padding: 0.4rem 0.8rem;
            border-radius: 8px;
            font-size: 0.75rem;
            font-weight: 700;
            cursor: pointer;
            border: none;
            transition: var(--transition);
        }
        .btn-block { background: #FFF9E6; color: #F1C40F; }
        .btn-unblock { background: #E8F8F0; color: #27AE60; }
        .btn-delete { background: #FDECEC; color: #EB5757; }
        .btn-action:hover { filter: brightness(0.9); transform: translateY(-2px); }
    </style>
</head>
<body>
    <aside class="sidebar">
        <div class="logo">
            <i class="fas fa-seedling"></i> <span>AGRITRADE</span>
        </div>
        <nav>
            <a href="admin_dashboard" class="active"><i class="fas fa-tachometer-alt"></i> <span>Overview</span></a>
            <a href="#users-section"><i class="fas fa-users"></i> <span>Users</span></a>
            <a href="#orders-section"><i class="fas fa-shopping-basket"></i> <span>Bookings</span></a>
            <a href="logout" style="margin-top: auto; border-top: 1px solid rgba(255,255,255,0.1); padding-top: 2rem;">
                <i class="fas fa-sign-out-alt"></i> <span>Logout</span>
            </a>
        </nav>
    </aside>

    <main class="main-content">
        <header>
            <div>
                <p style="color: #777; font-weight: 500;">Control Panel</p>
                <h1>Administrative Overview</h1>
            </div>
            <div class="user-profile">
                <div class="avatar">${sessionScope.user.username.substring(0,1).toUpperCase()}</div>
                <div style="display: flex; flex-direction: column;">
                    <span style="font-weight: 700; font-size: 0.9rem;">${sessionScope.user.username}</span>
                    <span style="font-size: 0.75rem; color: #888;">System Admin</span>
                </div>
            </div>
        </header>

        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon" style="background: #E8F8F0; color: #27AE60;"><i class="fas fa-wallet"></i></div>
                <div class="stat-info">
                    <h3>Total Revenue</h3>
                    <div class="value">₹ ${totalRevenue}</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon" style="background: #EAF2FF; color: #2F80ED;"><i class="fas fa-shopping-cart"></i></div>
                <div class="stat-info">
                    <h3>Active Bookings</h3>
                    <div class="value">${totalOrders}</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon" style="background: #FFF9E6; color: #F1C40F;"><i class="fas fa-users"></i></div>
                <div class="stat-info">
                    <h3>Total Users</h3>
                    <div class="value">${allUsers.size()}</div>
                </div>
            </div>
        </div>

        <section id="users-section" class="data-section" style="margin-bottom: 3rem;">
            <div class="section-header">
                <h2><i class="fas fa-user-shield" style="color: var(--primary);"></i> User Management</h2>
            </div>
            <table class="data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>User Details</th>
                        <th>Role</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="u" items="${allUsers}">
                        <tr>
                            <td>#${u.id}</td>
                            <td>
                                <div style="display: flex; flex-direction: column;">
                                    <span style="font-weight: 700; color: var(--dark);">${u.username}</span>
                                    <span style="font-size: 0.75rem; color: #888;">${u.email}</span>
                                </div>
                            </td>
                            <td><span class="badge" style="background: #f0f0f0; color: #666;">${u.role}</span></td>
                            <td>
                                <span class="badge ${u.status == 'ACTIVE' ? 'badge-success' : (u.status == 'BLOCKED' ? 'badge-danger' : 'badge-warning')}">
                                    ${u.status}
                                </span>
                            </td>
                            <td>
                                <form action="admin_dashboard" method="POST" style="display: flex; gap: 0.5rem;">
                                    <input type="hidden" name="userId" value="${u.id}">
                                    <c:choose>
                                        <c:when test="${u.status == 'ACTIVE'}">
                                            <button type="submit" name="action" value="block" class="btn-action btn-block">Block</button>
                                        </c:when>
                                        <c:otherwise>
                                            <button type="submit" name="action" value="unblock" class="btn-action btn-unblock">Unblock</button>
                                        </c:otherwise>
                                    </c:choose>
                                    <button type="submit" name="action" value="delete" class="btn-action btn-delete" onclick="return confirm('Delete this user permanently?')">Delete</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </section>

        <section id="orders-section" class="data-section">
            <div class="section-header">
                <h2><i class="fas fa-history" style="color: var(--accent);"></i> Bookings Overview</h2>
            </div>
            <table class="data-table">
                <thead>
                    <tr>
                        <th>Order ID</th>
                        <th>Buyer</th>
                        <th>Crop / Product</th>
                        <th>Farmer</th>
                        <th>Total Amount</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="o" items="${allOrders}">
                        <tr>
                            <td>#${o.id}</td>
                            <td><strong>${o.shippingAddress}</strong></td>
                            <td>${o.cropName}</td>
                            <td>${o.farmerName}</td>
                            <td><span style="font-weight: 800; color: var(--primary-dark);">₹ ${o.totalPrice}</span></td>
                            <td><span class="badge" style="background: #f1f5f9; color: #777;">${o.status}</span></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </section>
    </main>
</body>
</html>