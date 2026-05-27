<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Farmer Dashboard | AGRI TRADE</title>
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
                    <a href="dashboard" class="active"><i class="fas fa-home"></i> <span>Dashboard</span></a>
                    <a href="add_crop"><i class="fas fa-plus-circle"></i> <span>Add Crop Listing</span></a>
                    <a href="view_orders"><i class="fas fa-shopping-bag"></i> <span>My Orders</span></a>
                    <a href="profile"><i class="fas fa-user-circle"></i> <span>Profile</span></a>
                    <a href="logout"
                        style="margin-top: auto; border-top: 1px solid rgba(255,255,255,0.1); padding-top: 2rem;"><i
                            class="fas fa-sign-out-alt"></i> <span>Logout</span></a>
                </nav>
            </aside>

            <main class="main-content">
                <header>
                    <div>
                        <p style="color: #777; font-weight: 500;">Overview</p>
                        <h1>Welcome Back, ${user.username}!</h1>
                    </div>
                    <div class="user-profile">
                        <div class="avatar">${user.username.substring(0,1).toUpperCase()}</div>
                        <div style="display: flex; flex-direction: column;">
                            <span style="font-weight: 700; font-size: 0.9rem;">${user.username}</span>
                            <span style="font-size: 0.75rem; color: #888;">Farmer Partner</span>
                        </div>
                    </div>
                </header>

                <section class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-icon" style="background: #E8F8F0; color: #27AE60;">
                            <i class="fas fa-seedling"></i>
                        </div>
                        <div class="stat-info">
                            <h3>Total Listings</h3>
                            <div class="value">${myCrops.size()}</div>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon" style="background: #EAF2FF; color: #2F80ED;">
                            <i class="fas fa-box"></i>
                        </div>
                        <div class="stat-info">
                            <h3>Pending Orders</h3>
                            <div class="value">0</div>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon" style="background: #FFF9E6; color: #F1C40F;">
                            <i class="fas fa-star"></i>
                        </div>
                        <div class="stat-info">
                            <h3>Market Rating</h3>
                            <div class="value">${avgRating}</div>
                        </div>
                    </div>
                </section>

                <section style="display: grid; grid-template-columns: 2fr 1fr; gap: 2rem; margin-top: 2rem;">
                    <div class="data-section">
                        <div class="section-header">
                            <h2>My Crop Listings</h2>
                            <a href="add_crop" class="btn-dash btn-dash-primary">
                                <i class="fas fa-plus"></i> List New Crop
                            </a>
                        </div>

                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>Crop Details</th>
                                    <th>Quantity</th>
                                    <th>Price/kg</th>
                                    <th>Harvest Date</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="crop" items="${myCrops}">
                                    <tr>
                                        <td>
                                            <div style="display: flex; align-items: center; gap: 1rem;">
                                                <div
                                                    style="width: 46px; height: 46px; border-radius: 12px; display: flex; align-items: center; justify-content: center; flex-shrink: 0; overflow: hidden; background: #eee;">
                                                    <c:choose>
                                                        <c:when test="${not empty crop.imageUrl}">
                                                            <img src="${crop.imageUrl}" alt="" style="width: 100%; height: 100%; object-fit: cover;">
                                                        </c:when>
                                                        <c:otherwise>
                                                            <div style="width: 100%; height: 100%; background: linear-gradient(135deg, #27AE60, #2ECC71); display: flex; align-items: center; justify-content: center;">
                                                                <i class="fas fa-seedling" style="color: rgba(255,255,255,0.9); font-size: 1.2rem;"></i>
                                                            </div>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                                <div style="display: flex; flex-direction: column;">
                                                    <strong
                                                        style="font-size: 1rem; color: var(--dark);">${crop.cropName}</strong>
                                                    <span
                                                        style="font-size: 0.72rem; color: var(--primary-dark); font-weight: 700; margin-top: 0.2rem; background: #E8F8F0; padding: 2px 8px; border-radius: 4px; display: inline-block; text-transform: uppercase; letter-spacing: 0.5px;">
                                                        ${crop.category}
                                                    </span>
                                                </div>
                                            </div>
                                        </td>
                                        <td style="font-weight: 500;">${crop.quantity} kg</td>
                                        <td style="font-weight: 700; color: var(--primary-dark);">₹${crop.price}</td>
                                        <td style="color: #777; font-size: 0.9rem;">${crop.harvestDate}</td>
                                        <td>
                                            <span
                                                class="badge ${crop.status == 'AVAILABLE' ? 'badge-success' : 'badge-warning'}">
                                                ${crop.status}
                                            </span>
                                        </td>
                                        <td>
                                            <div style="display: flex; gap: 0.8rem;">
                                                <a href="edit_crop?id=${crop.id}" style="color: #2F80ED;"><i
                                                        class="fas fa-edit"></i></a>
                                                <a href="delete_crop?id=${crop.id}" style="color: #EB5757;"><i
                                                        class="fas fa-trash"></i></a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty myCrops}">
                                    <tr>
                                        <td colspan="6" style="text-align: center; padding: 4rem 0;">
                                            <div style="color: #ccc; margin-bottom: 1rem; font-size: 3rem;">
                                                <i class="fas fa-leaf"></i>
                                            </div>
                                            <p style="color: #999;">No crops listed yet. Start selling your harvest!</p>
                                        </td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>

                    <aside>
                        <div class="data-section" style="margin-bottom: 2rem;">
                            <h3>Market Insights</h3>
                            <div style="margin-top: 1.5rem;">
                                <div
                                    style="display: flex; justify-content: space-between; margin-bottom: 1rem; padding-bottom: 1rem; border-bottom: 1px solid #f9f9f9;">
                                    <span style="font-size: 0.9rem;">Rice Demand</span>
                                    <span style="color: #27AE60; font-weight: 700;">+15% ↑</span>
                                </div>
                                    <span style="font-size: 0.9rem;">Wheat Prices</span>
                                    <span style="color: #EB5757; font-weight: 700;">-2% ↓</span>
                                </div>
                                <p style="font-size: 0.8rem; color: #888;">Prices are currently stable across North India market hubs.</p>
                            </div>
                        </div>

                        <div class="data-section"
                            style="background: linear-gradient(135deg, #27AE60, #2ECC71); color: white;">
                            <h3 style="color: white;">Selling Tips</h3>
                            <ul
                                style="margin-top: 1.5rem; list-style: none; padding: 0; font-size: 0.85rem; line-height: 1.6;">
                                <li style="margin-bottom: 1rem;"><i class="fas fa-check-circle"
                                        style="margin-right: 0.5rem;"></i> Upload clear photos of your harvest to
                                    attract 2x more buyers.</li>
                                <li style="margin-bottom: 1rem;"><i class="fas fa-check-circle"
                                        style="margin-right: 0.5rem;"></i> List crops 1 week before harvest for
                                    advance booking.</li>
                                <li><i class="fas fa-check-circle" style="margin-right: 0.5rem;"></i> Keep your
                                    prices competitive based on market insights.</li>
                            </ul>
                        </div>
                    </aside>
                </section>
            </main>
        </body>

        </html>


        </html>