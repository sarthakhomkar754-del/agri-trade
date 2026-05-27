<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Login | AGRI TRADE</title>
        <link rel="stylesheet" href="css/style.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    </head>

    <body style="background: linear-gradient(135deg, #f0f7f2 0%, #e8f3ee 100%); min-height: 100vh;">
        <div class="auth-container">
            <div class="form-card">
                <div style="text-align: center; margin-bottom: 2.5rem;">
                    <a href="${pageContext.request.contextPath}/" style="text-decoration: none;">
                        <div class="logo"
                            style="color: var(--primary-dark); justify-content: center; font-size: 2.2rem; margin-bottom: 1rem;">
                            <i class="fas fa-seedling"></i> AGRI<span>TRADE</span>
                        </div>
                    </a>
                    <h2 style="font-size: 1.8rem; color: var(--dark);">Welcome Back</h2>
                    <p style="color: #777;">Secure access to your agricultural portal</p>
                </div>

                <form action="login" method="POST">
                    <div class="form-group">
                        <label
                            style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem;">Username</label>
                        <input type="text" name="username" placeholder="Enter your username" required>
                    </div>
                    <div class="form-group" style="position: relative;">
                        <label
                            style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem;">Password</label>
                        <input type="password" name="password" placeholder="••••••••" required>
                    </div>

                    <div
                        style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem;">
                        <label
                            style="display: flex; align-items: center; gap: 0.5rem; font-size: 0.85rem; cursor: pointer;">
                            <input type="checkbox" style="width: auto; margin-bottom: 0;"> Remember me
                        </label>
                        <a href="#"
                            style="font-size: 0.85rem; color: var(--primary-dark); text-decoration: none;">Forgot
                            password?</a>
                    </div>

                    <button type="submit" class="btn btn-main" style="width: 100%;">Sign In</button>
                </form>

                <div style="text-align: center; margin-top: 2rem; border-top: 1px solid #eee; padding-top: 1.5rem;">
                    <p style="color: #777; font-size: 0.95rem;">
                        New to the platform? <a href="register"
                            style="color: var(--primary-dark); font-weight: 600; text-decoration: none;">Create
                            Account</a>
                    </p>
                </div>
            </div>
        </div>
    </body>

    </html>