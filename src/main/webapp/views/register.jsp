<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Register | AGRI TRADE</title>
        <link rel="stylesheet" href="css/style.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            .role-cards {
                display: flex;
                gap: 1rem;
                margin-bottom: 2rem;
            }

            .role-card {
                flex: 1;
                padding: 1.5rem;
                border: 2px solid #eee;
                border-radius: 15px;
                cursor: pointer;
                text-align: center;
                transition: var(--transition);
                position: relative;
            }

            .role-card input {
                position: absolute;
                opacity: 0;
            }

            .role-card i {
                font-size: 2rem;
                margin-bottom: 0.5rem;
                display: block;
                color: #ccc;
            }

            .role-card:hover {
                border-color: var(--primary);
            }

            .role-card.selected {
                border-color: var(--primary);
                background: #f0f7f2;
            }

            .role-card.selected i {
                color: var(--primary);
            }
        </style>
    </head>

    <body style="background: linear-gradient(135deg, #f0f7f2 0%, #e8f3ee 100%); min-height: 100vh;">
        <div class="auth-container" style="padding: 4rem 5%;">
            <div class="form-card" style="max-width: 600px;">
                <div style="text-align: center; margin-bottom: 2.5rem;">
                    <a href="${pageContext.request.contextPath}/" style="text-decoration: none;">
                        <div class="logo"
                            style="color: var(--primary-dark); justify-content: center; font-size: 2.2rem; margin-bottom: 1rem;">
                            <i class="fas fa-seedling"></i> AGRI<span>TRADE</span>
                        </div>
                    </a>
                    <h2 style="font-size: 1.8rem; color: var(--dark);">Create Account</h2>
                    <p style="color: #777;">Join the future of agricultural commerce</p>
                </div>

                <form action="register" method="POST" id="registerForm">
                    <label style="display: block; margin-bottom: 1rem; font-weight: 600; font-size: 0.9rem;">I am
                        a:</label>
                    <div class="role-cards">
                        <label class="role-card selected" id="farmerCard">
                            <input type="radio" name="role" value="FARMER" checked onchange="updateRoles()">
                            <i class="fas fa-tractor"></i>
                            <strong>Farmer</strong>
                            <p style="font-size: 0.75rem; color: #777; margin: 0;">Sell my crops</p>
                        </label>
                        <label class="role-card" id="buyerCard">
                            <input type="radio" name="role" value="BUYER" onchange="updateRoles()">
                            <i class="fas fa-shopping-basket"></i>
                            <strong>Buyer</strong>
                            <p style="font-size: 0.75rem; color: #777; margin: 0;">Purchase fresh crops</p>
                        </label>
                    </div>

                    <div class="grid"
                        style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem; margin-bottom: 0;">
                        <div class="form-group">
                            <label
                                style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem;">Username</label>
                            <input type="text" name="username" placeholder="johndoe" required>
                        </div>
                        <div class="form-group">
                            <label
                                style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem;">Email</label>
                            <input type="email" name="email" placeholder="john@example.com" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label
                            style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem;">Password</label>
                        <input type="password" name="password" placeholder="Create a strong password" required>
                    </div>

                    <div class="form-group">
                        <label
                            style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem;">Confirm
                            Password</label>
                        <input type="password" name="confirm-password" placeholder="Repeat your password" required>
                    </div>

                    <button type="submit" class="btn btn-main" style="width: 100%; margin-top: 1rem;">Join
                        AgriTrade</button>
                </form>

                <div style="text-align: center; margin-top: 2rem; border-top: 1px solid #eee; padding-top: 1.5rem;">
                    <p style="color: #777; font-size: 0.95rem;">
                        Already have an account? <a href="login"
                            style="color: var(--primary-dark); font-weight: 600; text-decoration: none;">Sign In</a>
                    </p>
                </div>
            </div>
        </div>

        <script>
            function updateRoles() {
                const farmerCard = document.getElementById('farmerCard');
                const buyerCard = document.getElementById('buyerCard');
                const roles = document.getElementsByName('role');

                if (roles[0].checked) {
                    farmerCard.classList.add('selected');
                    buyerCard.classList.remove('selected');
                } else {
                    farmerCard.classList.remove('selected');
                    buyerCard.classList.add('selected');
                }
            }
        </script>
    </body>

    </html>