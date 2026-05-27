<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Add Listing | AGRI TRADE</title>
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
                <a href="add_crop" class="active"><i class="fas fa-plus-circle"></i> <span>Add Crop Listing</span></a>
                <a href="view_orders"><i class="fas fa-receipt"></i> <span>Manage Orders</span></a>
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
                    <p style="color: #777; font-weight: 500;">Inventory</p>
                    <h1>List New Crop</h1>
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

            <section style="max-width: 600px;">
                <div class="data-section">
                    <div class="section-header">
                        <h2>Crop Details</h2>
                    </div>

                    <form action="add_crop" method="POST">
                        <div class="form-group">
                            <label style="display: block; margin-bottom: 0.5rem; font-weight: 600;">Crop Name</label>
                            <input type="text" name="cropName" placeholder="e.g., Basmati Rice, Wheat" required>
                        </div>

                        <div class="form-group" style="margin-bottom: 1.5rem;">
                            <label style="display: block; margin-bottom: 0.5rem; font-weight: 600;">Category</label>
                            <select name="category" required
                                style="width: 100%; padding: 1rem; border: 1px solid #eee; border-radius: 12px; background: #fafafa; font-weight: 500; font-family: inherit;">
                                <option value="">Select a Category</option>
                                <option value="Grains">🌾 Grains</option>
                                <option value="Vegetables">🥦 Vegetables</option>
                                <option value="Fruits">🍎 Fruits</option>
                                <option value="Spices">🌶️ Spices</option>
                                <option value="Others">📦 Others</option>
                            </select>
                        </div>

                        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem; margin-bottom: 1.5rem;">
                            <div>
                                <label style="display: block; margin-bottom: 0.5rem; font-weight: 600;">Quantity
                                    (kg)</label>
                                <input type="number" name="quantity" placeholder="500" required>
                            </div>
                            <div>
                                <label style="display: block; margin-bottom: 0.5rem; font-weight: 600;">Price (per kg
                                    ₹)</label>
                                <input type="number" step="0.01" name="price" placeholder="45.50" required>
                            </div>
                        </div>

                        <div class="form-group" style="margin-bottom: 1.5rem;">
                            <label style="display: block; margin-bottom: 0.5rem; font-weight: 600;">Harvest Date</label>
                            <input type="date" name="harvestDate" required>
                        </div>

                        <div class="form-group" style="margin-bottom: 2rem;">
                            <label style="display: block; margin-bottom: 0.5rem; font-weight: 600;">Crop Image URL</label>
                            <div style="display: flex; gap: 1rem; align-items: center;">
                                <input type="url" name="imageUrl" id="imageUrl" placeholder="Paste image link (e.g. from Unsplash or Google)" 
                                    style="flex: 1;" oninput="document.getElementById('imgPreview').src = this.value || ''">
                                <div style="width: 60px; height: 60px; border-radius: 12px; border: 2px dashed #eee; overflow: hidden; display: flex; align-items: center; justify-content: center; background: #fafafa;">
                                    <img id="imgPreview" src="" alt="" style="width: 100%; height: 100%; object-fit: cover; display: block; border: none;">
                                    <i class="fas fa-image" style="color: #ccc; position: absolute; z-index: -1;"></i>
                                </div>
                            </div>
                            <p style="font-size: 0.75rem; color: #888; margin-top: 0.5rem;">Provide a public image link to help buyers see your produce.</p>
                        </div>

                        <div style="margin-top: 2rem; display: flex; gap: 1rem;">
                            <button type="submit" class="btn-dash btn-dash-primary"
                                style="flex: 2; justify-content: center;">
                                <i class="fas fa-check"></i> Publish Listing
                            </button>
                            <a href="farmer_dashboard" class="btn-dash"
                                style="flex: 1; border: 1px solid #eee; justify-content: center; color: #777;">
                                Cancel
                            </a>
                        </div>
                    </form>
                </div>
            </section>
        </main>
    </body>

    </html>