package com.agritrade.controller;

import com.agritrade.dao.OrderDAO;
import com.agritrade.model.Order;
import com.agritrade.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/place_order")
public class PlaceOrderServlet extends HttpServlet {
    private OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // GET requests should redirect to the dashboard
        response.sendRedirect("buyer_dashboard");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"BUYER".equals(user.getRole())) {
            System.err.println("PlaceOrderServlet: Unauthorized access attempt or session expired.");
            response.sendRedirect("login");
            return;
        }

        try {
            String cropIdStr = request.getParameter("cropId");
            String qtyStr = request.getParameter("orderQty");
            String priceStr = request.getParameter("price");

            System.out.println("PlaceOrderServlet: Received order request for CropID=" + cropIdStr + ", Qty=" + qtyStr
                    + ", UserID=" + user.getId());

            String paymentMethod = request.getParameter("paymentMethod");
            String shippingAddress = request.getParameter("shippingAddress");

            if (cropIdStr == null || qtyStr == null || priceStr == null || paymentMethod == null) {
                System.err.println("PlaceOrderServlet: Missing required parameters.");
                response.sendRedirect("buyer_dashboard?error=MissingParams");
                return;
            }

            int cropId = Integer.parseInt(cropIdStr);
            int qty = Integer.parseInt(qtyStr);
            double price = Double.parseDouble(priceStr);

            if (qty <= 0) {
                System.err.println("PlaceOrderServlet: Invalid quantity: " + qty);
                response.sendRedirect("buyer_dashboard?error=InvalidQuantity");
                return;
            }

            Order order = new Order();
            order.setBuyerId(user.getId());
            order.setCropId(cropId);
            order.setQuantity(qty);
            order.setTotalPrice(qty * price);
            order.setShippingAddress(shippingAddress);

            System.out.println("PlaceOrderServlet: Attempting to place order in DAO...");
            int orderId = orderDAO.placeOrder(order);

            if (orderId != -1) {
                // Create Payment Record
                com.agritrade.model.Payment payment = new com.agritrade.model.Payment();
                payment.setOrderId(orderId);
                payment.setAmount(order.getTotalPrice());
                payment.setPaymentMethod(paymentMethod);

                com.agritrade.dao.PaymentDAO paymentDAO = new com.agritrade.dao.PaymentDAO();
                paymentDAO.createPayment(payment);

                if ("ONLINE".equals(paymentMethod)) {
                    System.out.println("PlaceOrderServlet: Redirecting to payment gateway for OrderID=" + orderId);
                    response.sendRedirect("payment_gateway?orderId=" + orderId);
                } else {
                    System.out.println("PlaceOrderServlet: Order placed successfully (COD) for OrderID=" + orderId);
                    response.sendRedirect("my_orders?msg=OrderPlaced");
                }
            } else {
                System.err.println("PlaceOrderServlet: DAO returned failure for placeOrder.");
                response.sendRedirect("buyer_dashboard?error=OrderFailed");
            }
        } catch (NumberFormatException e) {
            System.err.println("PlaceOrderServlet: Number encoding error: " + e.getMessage());
            response.sendRedirect("buyer_dashboard?error=InvalidInput");
        } catch (Exception e) {
            System.err.println("PlaceOrderServlet: Unexpected error during order placement.");
            e.printStackTrace();
            response.sendRedirect("buyer_dashboard?error=ServerException");
        }
    }
}
