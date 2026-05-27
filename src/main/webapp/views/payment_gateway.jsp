<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Secure Checkout | AGRI TRADE</title>
            <link rel="stylesheet" href="css/dashboard.css">
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
            <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap"
                rel="stylesheet">
            <style>
                body {
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
                    margin: 0;
                    padding: 20px;
                }

                .checkout-container {
                    width: 100%;
                    max-width: 480px;
                    background: white;
                    border-radius: 30px;
                    box-shadow: 0 25px 50px rgba(0, 0, 0, 0.1);
                    overflow: hidden;
                    animation: slideUp 0.6s cubic-bezier(0.23, 1, 0.32, 1);
                }

                @keyframes slideUp {
                    from {
                        opacity: 0;
                        transform: translateY(40px);
                    }

                    to {
                        opacity: 1;
                        transform: translateY(0);
                    }
                }

                .checkout-header {
                    background: var(--dark);
                    color: white;
                    padding: 2.5rem;
                    text-align: center;
                    position: relative;
                }

                .checkout-header .logo {
                    font-size: 1.5rem;
                    font-weight: 800;
                    color: var(--primary);
                    margin-bottom: 0.5rem;
                }

                .checkout-header h2 {
                    font-size: 1.2rem;
                    font-weight: 500;
                    margin: 0;
                    opacity: 0.8;
                }

                .payment-summary {
                    padding: 2rem;
                    background: #fdfdfd;
                    border-bottom: 1px dashed #eee;
                }

                .summary-item {
                    display: flex;
                    justify-content: space-between;
                    margin-bottom: 0.8rem;
                    font-size: 0.95rem;
                    color: #666;
                }

                .summary-total {
                    display: flex;
                    justify-content: space-between;
                    margin-top: 1rem;
                    padding-top: 1rem;
                    border-top: 1px solid #eee;
                    font-size: 1.4rem;
                    font-weight: 800;
                    color: var(--dark);
                }

                .payment-methods {
                    padding: 2.5rem;
                }

                .method-tabs {
                    display: flex;
                    gap: 1rem;
                    margin-bottom: 2rem;
                }

                .method-tab {
                    flex: 1;
                    padding: 1rem;
                    border: 2px solid #f0f0f0;
                    border-radius: 15px;
                    text-align: center;
                    cursor: pointer;
                    transition: var(--transition);
                }

                .method-tab.active {
                    border-color: var(--primary);
                    background: #f0f7f2;
                }

                .method-tab i {
                    display: block;
                    font-size: 1.5rem;
                    margin-bottom: 0.5rem;
                    color: #ccc;
                }

                .method-tab.active i {
                    color: var(--primary);
                }

                .upi-simulation {
                    text-align: center;
                    padding: 1rem 0;
                }

                .qr-placeholder {
                    width: 150px;
                    height: 150px;
                    background: #f8f8f8;
                    margin: 0 auto 1.5rem;
                    border-radius: 15px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    position: relative;
                    border: 1px border #eee;
                }

                .qr-placeholder i {
                    font-size: 5rem;
                    color: #eee;
                }

                .qr-overlay {
                    position: absolute;
                    width: 100%;
                    height: 100%;
                    background: rgba(255, 255, 255, 0.8);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    border-radius: 15px;
                    font-size: 0.8rem;
                    font-weight: 700;
                    color: var(--primary-dark);
                }

                .pay-btn {
                    background: var(--primary);
                    color: white;
                    border: none;
                    width: 100%;
                    padding: 1.2rem;
                    border-radius: 15px;
                    font-size: 1.1rem;
                    font-weight: 700;
                    cursor: pointer;
                    transition: var(--transition);
                    margin-top: 1rem;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    gap: 0.8rem;
                }

                .pay-btn:hover {
                    background: var(--primary-dark);
                    transform: translateY(-2px);
                    box-shadow: 0 10px 20px rgba(46, 204, 113, 0.2);
                }

                .secure-badge {
                    text-align: center;
                    padding-bottom: 2rem;
                    font-size: 0.8rem;
                    color: #bbb;
                }

                .loading-overlay {
                    position: absolute;
                    top: 0;
                    left: 0;
                    width: 100%;
                    height: 100%;
                    background: white;
                    display: none;
                    flex-direction: column;
                    align-items: center;
                    justify-content: center;
                    z-index: 10;
                }

                .spinner {
                    width: 50px;
                    height: 50px;
                    border: 5px solid #f3f3f3;
                    border-top: 5px solid var(--primary);
                    border-radius: 50%;
                    animation: spin 1s linear infinite;
                    margin-bottom: 1.5rem;
                }

                @keyframes spin {
                    0% {
                        transform: rotate(0deg);
                    }

                    100% {
                        transform: rotate(360deg);
                    }
                }
            </style>
        </head>

        <body>
            <div class="checkout-container">
                <div class="loading-overlay" id="loader">
                    <div class="spinner"></div>
                    <h3 style="margin: 0;">Securing Payment...</h3>
                    <p style="color: #888;">Do not close or refresh this page</p>
                </div>

                <div class="checkout-header">
                    <div class="logo">AGRI<span>TRADE</span></div>
                    <h2>Secure Checkout Gateway</h2>
                </div>

                <div class="payment-summary">
                    <div class="summary-item">
                        <span>Order Reference</span>
                        <span style="font-weight: 600; color: #333;">#AT-${param.orderId}</span>
                    </div>
                    <div class="summary-item">
                        <span>Merchant</span>
                        <span style="font-weight: 600; color: #333;">AgriTrade Direct Ltd.</span>
                    </div>
                    <div class="summary-total">
                        <span>Total Amount</span>
                        <span>₹${amount}</span>
                    </div>
                </div>

                <div class="payment-methods">
                    <div class="method-tabs">
                        <div class="method-tab active">
                            <i class="fas fa-qrcode"></i>
                            <span style="font-size: 0.8rem; font-weight: 700;">UPI / QR</span>
                        </div>
                        <div class="method-tab">
                            <i class="fas fa-credit-card"></i>
                            <span style="font-size: 0.8rem; font-weight: 700;">Card</span>
                        </div>
                        <div class="method-tab">
                            <i class="fas fa-university"></i>
                            <span style="font-size: 0.8rem; font-weight: 700;">NetBank</span>
                        </div>
                    </div>

                    <div class="upi-simulation">
                        <div class="qr-placeholder">
                            <i class="fas fa-qrcode"></i>
                            <div class="qr-overlay">SIMULATED QR</div>
                        </div>
                        <p style="font-size: 0.85rem; color: #777; margin-bottom: 2rem;">Scan the QR code above or
                            authorize through your UPI app.</p>

                        <form id="paymentForm" action="process_payment" method="POST">
                            <input type="hidden" name="orderId" value="${param.orderId}">
                            <button type="submit" class="pay-btn" onclick="startLoading(event)">
                                <i class="fas fa-lock"></i> Authorize & Pay ₹${amount}
                            </button>
                        </form>
                    </div>
                </div>

                <div class="secure-badge">
                    <i class="fas fa-shield-alt"></i> 256-bit SSL Encrypted Simulation
                </div>
            </div>

            <script>
                function startLoading(e) {
                    e.preventDefault();
                    document.getElementById('loader').style.display = 'flex';
                    setTimeout(() => {
                        document.getElementById('paymentForm').submit();
                    }, 2500);
                }
            </script>
        </body>

        </html>