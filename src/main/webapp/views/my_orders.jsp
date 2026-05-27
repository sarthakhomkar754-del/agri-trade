<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>My Orders | AGRI TRADE</title>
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
                    <a href="buyer_dashboard"><i class="fas fa-search"></i> <span>Browse Crops</span></a>
                    <a href="my_orders" class="active"><i class="fas fa-shopping-cart"></i> <span>My Orders</span></a>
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
                        <p style="color: #777; font-weight: 500;">History</p>
                        <h1>My Order History</h1>
                    </div>
                    <div class="user-profile">
                        <div class="avatar" style="background: linear-gradient(135deg, #F2994A, #F2C94C);">
                            ${user.username.substring(0,1).toUpperCase()}</div>
                        <div style="display: flex; flex-direction: column;">
                            <span style="font-weight: 700; font-size: 0.9rem;">${user.username}</span>
                            <span style="font-size: 0.75rem; color: #888;">Premium Buyer</span>
                        </div>
                    </div>
                </header>

                <c:if test="${not empty param.msg}">
                    <div class="alert alert-success">
                        <i class="fas fa-check-circle"></i>
                        <span>${param.msg}</span>
                    </div>
                </c:if>
                <c:if test="${not empty param.error}">
                    <div class="alert alert-error">
                        <i class="fas fa-exclamation-circle"></i>
                        <span>${param.error}</span>
                    </div>
                </c:if>

                <section class="data-section">
                    <div class="section-header">
                        <h2>Recent Orders</h2>
                    </div>

                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Crop Name</th>
                                <th>Quantity</th>
                                <th>Total Price</th>
                                <th>Date Ordered</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="order" items="${myOrders}">
                                <tr>
                                    <td>
                                        <div style="display: flex; flex-direction: column;">
                                            <strong>#AT-${order.id}</strong>
                                            <c:if test="${not empty order.trackingId}">
                                                <span
                                                    style="font-size: 0.7rem; color: #56CCF2; font-weight: 700; background: #e0f7ff; padding: 2px 6px; border-radius: 4px; display: inline-block; margin-top: 4px;">
                                                    <i class="fas fa-truck-fast"></i> ${order.trackingId}
                                                </span>
                                            </c:if>
                                        </div>
                                    </td>
                                    <td>
                                        <div style="display: flex; flex-direction: column; gap: 4px;">
                                            <span style="font-weight: 600;">${order.cropName}</span>
                                            <span style="font-size: 0.75rem; color: #888;">
                                                <i class="fas fa-location-arrow" style="font-size: 0.7rem;"></i>
                                                ${order.shippingAddress}
                                            </span>
                                        </div>
                                    </td>
                                    <td>${order.quantity} kg</td>
                                    <td><span
                                            style="font-weight: 700; color: var(--primary-dark);">₹${order.totalPrice}</span>
                                    </td>
                                    <td style="color: #888; font-size: 0.9rem;">${order.orderDate}</td>
                                    <td>
                                        <span
                                            class="badge ${order.status == 'PENDING' ? 'badge-warning' : (order.status == 'REJECTED' ? 'badge-danger' : 'badge-success')}">
                                            ${order.status}
                                        </span>
                                    </td>
                                    <td>
                                        <c:if test="${order.status == 'ACCEPTED'}">
                                            <button
                                                onclick="document.getElementById('reviewForm_${order.id}').style.display='block'"
                                                class="btn-dash btn-dash-primary"
                                                style="padding: 0.5rem 1rem; font-size: 0.8rem;">
                                                Confirm Receipt & Rate
                                            </button>
                                            <div id="reviewForm_${order.id}"
                                                style="display:none; background:#fefefe; padding:1.5rem; border-radius:12px; margin-top:10px; border: 1px solid #ddd; box-shadow: 0 10px 25px rgba(0,0,0,0.1);">
                                                <form action="add_review" method="POST">
                                                    <input type="hidden" name="orderId" value="${order.id}">
                                                    <input type="hidden" name="farmerId" value="${order.farmerId}">
                                                    <div style="margin-bottom: 1rem;">
                                                        <label
                                                            style="display: block; margin-bottom: 0.5rem; font-size: 0.85rem; font-weight: 600;">How
                                                            was the quality?</label>
                                                        <select name="rating" required
                                                            style="width:100%; padding:0.8rem; border-radius:8px; border:1px solid #ddd; font-weight: 600;">
                                                            <option value="5">⭐⭐⭐⭐⭐ Outstanding</option>
                                                            <option value="4">⭐⭐⭐⭐ Great</option>
                                                            <option value="3">⭐⭐⭐ Good</option>
                                                            <option value="2">⭐⭐ Fair</option>
                                                            <option value="1">⭐ Poor</option>
                                                        </select>
                                                    </div>
                                                    <div style="margin-bottom: 1rem;">
                                                        <label
                                                            style="display: block; margin-bottom: 0.5rem; font-size: 0.85rem; font-weight: 600;">Write
                                                            a comment (Optional)</label>
                                                        <textarea name="comment"
                                                            placeholder="Quality, packing, delivery speed..."
                                                            style="width:100%; padding:0.8rem; border-radius:8px; border:1px solid #ddd; height: 80px; font-size: 0.85rem;"></textarea>
                                                    </div>
                                                    <button type="submit" class="btn-dash btn-dash-primary"
                                                        style="width:100%; justify-content: center; height: 45px;">
                                                        Submit Review
                                                    </button>
                                                </form>
                                            </div>
                                        </c:if>
                                        <c:if test="${order.status == 'COMPLETED'}">
                                            <div
                                                style="color: var(--primary); font-weight: 700; display: flex; align-items: center; gap: 0.4rem; font-size: 0.9rem;">
                                                <i class="fas fa-certificate"></i> Completed
                                            </div>
                                        </c:if>
                                        <c:if test="${order.status == 'PENDING'}">
                                            <div style="display: flex; flex-direction: column;">
                                                <span
                                                    style="color: #f2994a; font-size: 0.8rem; font-weight: 600;">Processing...</span>
                                                <span style="color: #999; font-size: 0.7rem;">Waiting for farmer
                                                    approval</span>
                                            </div>
                                        </c:if>
                                        <c:if test="${order.status == 'REJECTED'}">
                                            <span style="color: #eb5757; font-weight: 600; font-size: 0.9rem;">Order
                                                Cancelled</span>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty myOrders}">
                                <tr>
                                    <td colspan="7" style="text-align: center; padding: 5rem 0;">
                                        <div style="font-size: 4rem; color: #eee; margin-bottom: 1.5rem;">
                                            <i class="fas fa-box-open"></i>
                                        </div>
                                        <h3 style="color: #999;">No orders placed yet.</h3>
                                        <p style="color: #bbb; margin-top: 0.5rem;">Start exploring the marketplace to
                                            find fresh produce!</p>
                                        <a href="buyer_dashboard" class="btn-dash btn-dash-primary"
                                            style="margin-top: 1.5rem;">Browse Market</a>
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </section>
            </main>
        </body>

        </html>