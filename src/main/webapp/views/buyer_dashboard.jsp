<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Buyer Dashboard | AGRI TRADE</title>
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
                    <a href="buyer_dashboard" class="active"><i class="fas fa-search"></i> <span>Browse Crops</span></a>
                    <a href="my_orders"><i class="fas fa-shopping-cart"></i> <span>My Orders</span></a>
                    <a href="profile"><i class="fas fa-user-circle"></i> <span>Profile</span></a>
                    <a href="logout"
                        style="margin-top: auto; border-top: 1px solid rgba(255,255,255,0.1); padding-top: 2rem;"><i
                            class="fas fa-sign-out-alt"></i> <span>Logout</span></a>
                </nav>
            </aside>

            <main class="main-content">
                <header>
                    <div>
                        <p style="color: #777; font-weight: 500;">Marketplace</p>
                        <h1>Welcome, ${user.username}!</h1>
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

                <section class="search-container"
                    style="background: white; padding: 2.5rem; border-radius: 24px; box-shadow: 0 10px 30px rgba(0,0,0,0.03); margin-bottom: 3rem;">
                    <h2 style="margin-bottom: 2rem; font-size: 1.5rem; font-weight: 800; color: var(--dark);">
                        <i class="fas fa-search-location" style="color: var(--primary); margin-right: 0.5rem;"></i> Find
                        Fresh Produce
                    </h2>
                    <form action="buyer_dashboard" method="GET" class="search-form"
                        style="display: grid; grid-template-columns: 2fr 1fr 1fr 1fr auto; gap: 1rem; align-items: center;">
                        <div style="position: relative;">
                            <i class="fas fa-search"
                                style="position: absolute; left: 15px; top: 50%; transform: translateY(-50%); color: #ccc;"></i>
                            <input type="text" name="query" placeholder="Search Wheat, Rice..." value="${param.query}"
                                style="width: 100%; padding: 1rem 1rem 1rem 3rem; border: 1px solid #f0f0f0; border-radius: 12px; background: #fafafa; font-weight: 500;">
                        </div>
                        <select name="category"
                            style="padding: 1rem; border: 1px solid #f0f0f0; border-radius: 12px; background: #fafafa; font-weight: 600; color: #555;">
                            <option value="">All Categories</option>
                            <option value="Grains" ${param.category=='Grains' ? 'selected' : '' }>🌾 Grains</option>
                            <option value="Vegetables" ${param.category=='Vegetables' ? 'selected' : '' }>🥦 Vegetables
                            </option>
                            <option value="Fruits" ${param.category=='Fruits' ? 'selected' : '' }>🍎 Fruits</option>
                            <option value="Spices" ${param.category=='Spices' ? 'selected' : '' }>🌶️ Spices</option>
                            <option value="Others" ${param.category=='Others' ? 'selected' : '' }>📦 Others</option>
                        </select>
                        <input type="text" name="location" placeholder="Location" value="${param.location}"
                            style="padding: 1rem; border: 1px solid #f0f0f0; border-radius: 12px; background: #fafafa; font-weight: 500;">
                        <input type="number" name="maxPrice" placeholder="Max Price (₹)" value="${param.maxPrice}"
                            style="padding: 1rem; border: 1px solid #f0f0f0; border-radius: 12px; background: #fafafa; font-weight: 500;">
                        <button type="submit" class="btn-dash btn-dash-primary"
                            style="padding: 1rem 2rem; height: 55px; border-radius: 12px;">
                            <i class="fas fa-filter"></i> Search
                        </button>
                    </form>
                </section>

                <section style="display: grid; grid-template-columns: 2fr 1fr; gap: 2rem; align-items: start;">
                    <div class="crop-market">
                        <h2 style="margin-bottom: 2rem;">Available for Purchase</h2>
                        <div class="crop-grid"
                            style="display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 1.5rem;">
                            <c:forEach var="crop" items="${availableCrops}">
                                <div class="crop-card"
                                    style="background: white; border-radius: 20px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.05); transition: transform 0.3s ease; border: 1px solid #f9f9f9;">
                                    <div style="height: 160px; position: relative; overflow: hidden; background: #eee;">
                                        <c:choose>
                                            <c:when test="${not empty crop.imageUrl}">
                                                <img src="${crop.imageUrl}" alt="${crop.cropName}" style="width: 100%; height: 100%; object-fit: cover;">
                                            </c:when>
                                            <c:otherwise>
                                                <div style="width: 100%; height: 100%; background: linear-gradient(135deg, #27AE60, #2ECC71); display: flex; align-items: center; justify-content: center; gap: 0.8rem;">
                                                    <i class="fas fa-leaf" style="font-size: 1.8rem; color: rgba(255,255,255,0.5);"></i>
                                                </div>
                                            </c:otherwise>
                                        </c:choose>
                                        <span style="position: absolute; top: 15px; left: 15px; color: white; font-weight: 800; font-size: 0.75rem; letter-spacing: 1px; text-transform: uppercase; background: rgba(0,0,0,0.4); padding: 0.4rem 1rem; border-radius: 8px; backdrop-filter: blur(4px);">${crop.category}</span>
                                    </div>
                                    <div class="crop-details" style="padding: 1.5rem;">
                                        <div
                                            style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 0.5rem;">
                                            <h3
                                                style="margin: 0; font-size: 1.25rem; font-weight: 700; color: var(--dark);">
                                                ${crop.cropName}</h3>
                                            <span
                                                style="color: var(--primary-dark); font-weight: 800; font-size: 1.1rem;">₹${crop.price}/kg</span>
                                        </div>
                                        <p
                                            style="color: #777; font-size: 0.85rem; margin-bottom: 1.2rem; display: flex; align-items: center; gap: 0.5rem;">
                                            <i class="fas fa-calendar-alt" style="color: var(--accent);"></i> Harvested:
                                            ${crop.harvestDate} | <i class="fas fa-layer-group"></i> ${crop.quantity}kg
                                            left
                                        </p>

                                        <form action="place_order" method="POST"
                                            style="border-top: 1px solid #f5f5f5; padding-top: 1.2rem; margin-top: 1rem;">
                                            <input type="hidden" name="cropId" value="${crop.id}">
                                            <input type="hidden" name="price" value="${crop.price}">

                                            <div
                                                style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem; margin-bottom: 1rem;">
                                                <div>
                                                    <label
                                                        style="font-size: 0.75rem; font-weight: 700; color: #aaa; text-transform: uppercase;">Quantity
                                                        (kg)</label>
                                                    <input type="number" name="orderQty" min="1" max="${crop.quantity}"
                                                        value="1"
                                                        style="width: 100%; padding: 0.7rem; border: 1px solid #eee; border-radius: 10px; font-weight: 600; background: #fafafa;">
                                                </div>
                                                <div>
                                                    <label
                                                        style="font-size: 0.75rem; font-weight: 700; color: #aaa; text-transform: uppercase;">Payment</label>
                                                    <select name="paymentMethod"
                                                        style="width: 100%; padding: 0.7rem; border: 1px solid #eee; border-radius: 10px; background: #fafafa; font-weight: 500;">
                                                        <option value="COD">C.O.D</option>
                                                        <option value="ONLINE">Online Pay</option>
                                                    </select>
                                                </div>
                                            </div>

                                            <div style="margin-bottom: 1.5rem;">
                                                <label
                                                    style="font-size: 0.75rem; font-weight: 700; color: #aaa; text-transform: uppercase;">Delivery
                                                    Address</label>
                                                <textarea name="shippingAddress"
                                                    placeholder="Enter your full address for delivery..." required
                                                    style="width: 100%; padding: 0.8rem; border: 1px solid #eee; border-radius: 12px; font-size: 0.85rem; height: 65px; resize: none; background: #fafafa; transition: border-color 0.3s;"></textarea>
                                            </div>

                                            <button type="submit" class="btn-dash btn-dash-primary"
                                                style="width: 100%; justify-content: center; height: 50px; font-weight: 700; letter-spacing: 0.5px;">
                                                <i class="fas fa-bolt"></i> Order & Pay
                                            </button>
                                        </form>
                                    </div>
                                </div>
                            </c:forEach>
                            <c:if test="${empty availableCrops}">
                                <div style="grid-column: 1 / -1; text-align: center; padding: 5rem 0;">
                                    <i class="fas fa-search"
                                        style="font-size: 4rem; color: #eee; margin-bottom: 1.5rem; display: block;"></i>
                                    <h3 style="color: #999;">No crops found matching your criteria.</h3>
                                    <p style="color: #bbb;">Try adjusting your filters or check back later.</p>
                                </div>
                            </c:if>
                        </div>
                    </div>

                    <aside>
                        <div class="data-section" style="margin-bottom: 2rem;">
                            <h3>Market Trends</h3>
                            <div style="margin-top: 1.5rem;">
                                <div
                                    style="display: flex; gap: 1rem; align-items: center; margin-bottom: 1.2rem; padding-bottom: 1rem; border-bottom: 1px solid #f9f9f9;">
                                    <div
                                        style="width: 40px; height: 40px; border-radius: 10px; background: #EAF2FF; color: #2F80ED; display: flex; align-items: center; justify-content: center;">
                                        <i class="fas fa-chart-line"></i>
                                    </div>
                                    <div>
                                        <h4 style="font-size: 0.9rem; margin: 0;">Organic Produce</h4>
                                        <p style="font-size: 0.75rem; color: #888; margin: 0;">High search volume this
                                            week
                                        </p>
                                    </div>
                                </div>
                                <div style="display: flex; gap: 1rem; align-items: center; margin-bottom: 1rem;">
                                    <div
                                        style="width: 40px; height: 40px; border-radius: 10px; background: #FFF9E6; color: #F1C40F; display: flex; align-items: center; justify-content: center;">
                                        <i class="fas fa-clock"></i>
                                    </div>
                                    <div>
                                        <h4 style="font-size: 0.9rem; margin: 0;">Morning Fresh</h4>
                                        <p style="font-size: 0.75rem; color: #888; margin: 0;">New arrivals every 6:00
                                            AM
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="data-section"
                            style="background: linear-gradient(135deg, #2F80ED, #56CCF2); color: white;">
                            <h3 style="color: white;">Smart Buyer Tips</h3>
                            <ul
                                style="margin-top: 1.5rem; list-style: none; padding: 0; font-size: 0.85rem; line-height: 1.6;">
                                <li style="margin-bottom: 1rem;"><i class="fas fa-shield-alt"
                                        style="margin-right: 0.5rem;"></i> Direct trade ensures 20-30% better pricing
                                    than local markets.</li>
                                <li style="margin-bottom: 1rem;"><i class="fas fa-truck"
                                        style="margin-right: 0.5rem;"></i> Bulk orders over 500kg often qualify for
                                    logistic discounts.</li>
                                <li><i class="fas fa-star" style="margin-right: 0.5rem;"></i> Always check farmer
                                    ratings before placing large orders.</li>
                            </ul>
                        </div>
                    </aside>
                </section>
            </main>
        </body>

        </html>