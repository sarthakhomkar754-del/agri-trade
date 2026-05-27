<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Manage Orders | AGRI TRADE</title>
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
                    <a href="farmer_dashboard"><i class="fas fa-chart-line"></i> <span>Dashboard</span></a>
                    <a href="add_crop"><i class="fas fa-plus-circle"></i> <span>Add Crop Listing</span></a>
                    <a href="view_orders" class="active"><i class="fas fa-receipt"></i> <span>Manage Orders</span></a>
                    <a href="profile"><i class="fas fa-user-circle"></i> <span>Profile</span></a>
                    <a href="logout"
                        style="margin-top: auto; border-top: 1px solid rgba(255,255,255,0.1); padding-top: 2rem;">
                        <i class="fas fa-sign-out-alt"></i> <span>Logout</span>
                    </a>
                </nav>
            </aside>

            <main class="main-content">
                <header>
                    <div>
                        <p style="color: #777; font-weight: 500;">Farmer Console</p>
                        <h1>Orders for Your Crops</h1>
                    </div>
                    <div class="user-profile">
                        <div class="avatar"
                            style="background: linear-gradient(135deg, var(--primary), var(--primary-dark));">
                            ${user.username.substring(0,1).toUpperCase()}</div>
                        <div style="display: flex; flex-direction: column;">
                            <span style="font-weight: 700; font-size: 0.9rem;">${user.username}</span>
                            <span style="font-size: 0.75rem; color: #888;">Verified Farmer</span>
                        </div>
                    </div>
                </header>

                <c:if test="${not empty param.msg}">
                    <div class="alert alert-success">
                        <i class="fas fa-check-circle"></i>
                        <span>${param.msg}</span>
                    </div>
                </c:if>

                <section class="data-section">
                    <div class="section-header">
                        <h2>Incoming Order Requests</h2>
                    </div>

                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Crop Item</th>
                                <th>Buyer & Shipping</th>
                                <th>Quantity</th>
                                <th>Est. Revenue</th>
                                <th>Date</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="order" items="${farmerOrders}">
                                <tr>
                                    <td>
                                        <div style="display: flex; flex-direction: column;">
                                            <strong>#AT-${order.id}</strong>
                                            <c:if test="${not empty order.trackingId}">
                                                <span
                                                    style="font-size: 0.7rem; color: #fff; font-weight: 700; background: var(--primary); padding: 2px 6px; border-radius: 4px; display: inline-block; margin-top: 4px;">
                                                    <i class="fas fa-barcode"></i> ${order.trackingId}
                                                </span>
                                            </c:if>
                                        </div>
                                    </td>
                                    <td>
                                        <div style="display: flex; align-items: center; gap: 0.8rem;">
                                            <i class="fas fa-box-open" style="color: var(--primary-dark);"></i>
                                            <span style="font-weight: 600;">${order.cropName}</span>
                                        </div>
                                    </td>
                                    <td>
                                        <div
                                            style="display: flex; align-items: flex-start; gap: 0.5rem; flex-direction: column;">
                                            <div style="display: flex; align-items: center; gap: 0.5rem;">
                                                <div
                                                    style="width: 24px; height: 24px; border-radius: 50%; background: #eef2ff; color: #4f46e5; display: flex; align-items: center; justify-content: center; font-size: 0.75rem; font-weight: 800;">
                                                    ${order.farmerName.substring(0,1).toUpperCase()}
                                                </div>
                                                <span style="font-weight: 600;">${order.farmerName}</span>
                                            </div>
                                            <span
                                                style="font-size: 0.75rem; color: #777; line-height: 1.4; display: block; max-width: 200px;">
                                                <i class="fas fa-truck" style="color: #aaa; margin-right: 4px;"></i>
                                                ${order.shippingAddress}
                                            </span>
                                        </div>
                                    </td>
                                    <td><span
                                            style="background: #fafafa; padding: 4px 8px; border-radius: 6px; font-weight: 600;">${order.quantity}
                                            kg</span></td>
                                    <td><span
                                            style="font-weight: 800; color: var(--primary-dark); font-size: 1.1rem;">₹${order.totalPrice}</span>
                                    </td>
                                    <td style="color: #888; font-size: 0.85rem;">${order.orderDate}</td>
                                    <td>
                                        <span
                                            class="badge ${order.status == 'PENDING' ? 'badge-warning' : (order.status == 'REJECTED' ? 'badge-danger' : 'badge-success')}">
                                            ${order.status}
                                        </span>
                                    </td>
                                    <td>
                                        <c:if test="${order.status == 'PENDING'}">
                                            <div style="display: flex; gap: 0.5rem;">
                                                <a href="update_order_status?id=${order.id}&status=ACCEPTED"
                                                    class="btn-dash btn-dash-primary"
                                                    style="padding: 0.5rem 1rem; font-size: 0.8rem; background: var(--primary);">
                                                    <i class="fas fa-check"></i> Accept
                                                </a>
                                                <a href="update_order_status?id=${order.id}&status=REJECTED"
                                                    class="btn-dash"
                                                    style="padding: 0.5rem 1rem; font-size: 0.8rem; background: #EB5757; color: white;">
                                                    <i class="fas fa-times"></i> Reject
                                                </a>
                                            </div>
                                        </c:if>
                                        <c:if test="${order.status == 'ACCEPTED'}">
                                            <span
                                                style="color: var(--primary); font-size: 0.85rem; font-weight: 600; display: flex; align-items: center; gap: 4px;">
                                                <i class="fas fa-box"></i> Pack & Ship
                                            </span>
                                        </c:if>
                                        <c:if test="${order.status == 'COMPLETED'}">
                                            <span
                                                style="color: #27ae60; font-size: 0.85rem; font-weight: 600; display: flex; align-items: center; gap: 4px;">
                                                <i class="fas fa-check-double"></i> Delivered
                                            </span>
                                        </c:if>
                                        <c:if test="${order.status == 'REJECTED'}">
                                            <span
                                                style="color: #eb5757; font-size: 0.85rem; font-style: italic;">Cancelled</span>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty farmerOrders}">
                                <tr>
                                    <td colspan="8" style="text-align: center; padding: 5rem 0;">
                                        <div style="font-size: 4rem; color: #f0f0f0; margin-bottom: 1.5rem;">
                                            <i class="fas fa-pallet"></i>
                                        </div>
                                        <h3 style="color: #888;">No orders to fulfill yet</h3>
                                        <p
                                            style="color: #aaa; margin-top: 0.5rem; max-width: 400px; margin-left: auto; margin-right: auto;">
                                            Once buyers purchase your fresh produce, their orders and shipping details
                                            will appear here.
                                        </p>
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </section>
            </main>
        </body>

        </html>