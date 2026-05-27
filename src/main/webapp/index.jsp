<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>AGRI TRADE | Direct Farm-to-Buyer Portal</title>
        <link rel="stylesheet" href="css/style.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    </head>

    <body>
        <nav id="navbar">
            <div class="logo">
                <i class="fas fa-seedling"></i> AGRI<span>TRADE</span>
            </div>
            <div class="nav-links">
                <a href="#about">About</a>
                <a href="#features">Features</a>
                <a href="#how-it-works">How It Works</a>
                <a href="login">Login</a>
                <a href="register" class="btn-nav">Join Now</a>
            </div>
        </nav>

        <header class="hero">
            <div class="hero-content">
                <h1 class="playfair">Eliminate Middlemen, <br><span>Empower Farmers.</span></h1>
                <p>The next generation decentralized marketplace for agriculture. Direct commerce for a fairer, more
                    transparent food system.</p>
                <div class="cta-btns">
                    <a href="register?role=FARMER" class="btn btn-main">Start Selling</a>
                    <a href="register?role=BUYER" class="btn btn-glass">Browse Market</a>
                </div>
            </div>
        </header>

        <section class="stats">
            <div class="stat-item">
                <h2>15k+</h2>
                <p>Active Farmers</p>
            </div>
            <div class="stat-item">
                <h2>₹2.5Cr</h2>
                <p>Trade Volume</p>
            </div>
            <div class="stat-item">
                <h2>45+</h2>
                <p>Crop Varieties</p>
            </div>
            <div class="stat-item">
                <h2>100%</h2>
                <p>Direct Trade</p>
            </div>
        </section>

        <section id="features" class="section">
            <span class="section-tag">Premium Features</span>
            <h2 class="section-title">Why AGRI TRADE Matters</h2>
            <div class="grid">
                <div class="card">
                    <i class="fas fa-handshake"></i>
                    <h3>Direct Commerce</h3>
                    <p>Cut out the commission-hungry middlemen. Buy and sell directly with verified partners on your own
                        terms.</p>
                </div>
                <div class="card">
                    <i class="fas fa-shield-halved"></i>
                    <h3>Transparent Pricing</h3>
                    <p>Real-time market analytics and transparent pricing history ensure you always get the best value
                        for your produce.</p>
                </div>
                <div class="card">
                    <i class="fas fa-truck-fast"></i>
                    <h3>Efficient Logistics</h3>
                    <p>Integrated tracking and verified transport partners to ensure your crops reach the buyer in peak
                        condition.</p>
                </div>
            </div>
        </section>

        <section id="how-it-works" class="section" style="background: #f0f7f2;">
            <span class="section-tag">Simple Process</span>
            <h2 class="section-title">How It Works</h2>
            <div class="grid">
                <div class="card" style="text-align: center;">
                    <h2 style="font-size: 4rem; color: #eef; position: absolute; top: 10px; right: 20px;">01</h2>
                    <h3>Register</h3>
                    <p>Create your profile as a Farmer/Buyer. Verify your identity to build trust within our community.
                    </p>
                </div>
                <div class="card" style="text-align: center;">
                    <h2 style="font-size: 4rem; color: #eef; position: absolute; top: 10px; right: 20px;">02</h2>
                    <h3>List / Browse</h3>
                    <p>Farmers list their crops with photos and prices. Buyers browse the fresh marketplace in
                        real-time.</p>
                </div>
                <div class="card" style="text-align: center;">
                    <h2 style="font-size: 4rem; color: #eef; position: absolute; top: 10px; right: 20px;">03</h2>
                    <h3>Trade</h3>
                    <p>Directly communicate, settle orders securely, and arrange for delivery through our portal.</p>
                </div>
            </div>
        </section>

        <footer>
            <div class="footer-grid">
                <div class="footer-col">
                    <div class="logo" style="color: white; margin-bottom: 2rem;">
                        <i class="fas fa-seedling"></i> AGRI<span>TRADE</span>
                    </div>
                    <p style="margin-bottom: 2rem;">Empowering the backbone of our nation through technology and
                        transparency in agricultural trade.</p>
                    <div class="socials" style="display: flex; gap: 1rem; font-size: 1.5rem;">
                        <a href="#" style="color: white;"><i class="fab fa-facebook"></i></a>
                        <a href="#" style="color: white;"><i class="fab fa-twitter"></i></a>
                        <a href="#" style="color: white;"><i class="fab fa-instagram"></i></a>
                    </div>
                </div>
                <div class="footer-col">
                    <h4>Platform</h4>
                    <ul>
                        <li><a href="#">Marketplace</a></li>
                        <li><a href="#">Farmer Success</a></li>
                        <li><a href="#">Buyer Guide</a></li>
                        <li><a href="#">Logistics Partners</a></li>
                    </ul>
                </div>
                <div class="footer-col">
                    <h4>Company</h4>
                    <ul>
                        <li><a href="#">About Us</a></li>
                        <li><a href="#">Careers</a></li>
                        <li><a href="#">Press Kit</a></li>
                        <li><a href="#">Contact</a></li>
                    </ul>
                </div>
                <div class="footer-col">
                    <h4>Legal</h4>
                    <ul>
                        <li><a href="#">Privacy Policy</a></li>
                        <li><a href="#">Terms of Service</a></li>
                        <li><a href="#">Trade Guard</a></li>
                    </ul>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2026 AGRI TRADE Tech Solutions. Dedicated to Indian Farmers.</p>
            </div>
        </footer>

        <script>
            window.onscroll = function () {
                var nav = document.getElementById('navbar');
                if (window.pageYOffset > 50) {
                    nav.classList.add('scrolled');
                } else {
                    nav.classList.remove('scrolled');
                }
            };
        </script>
    </body>

    </html>