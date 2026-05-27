package com.agritrade.controller;

import com.agritrade.dao.OrderDAO;
import com.agritrade.dao.PaymentDAO;
import com.agritrade.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/process_payment")
public class ProcessPaymentServlet extends HttpServlet {
    private PaymentDAO paymentDAO = new PaymentDAO();
    private OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"BUYER".equals(user.getRole())) {
            response.sendRedirect("login");
            return;
        }

        try {
            String orderIdStr = request.getParameter("orderId");

            if (orderIdStr == null || orderIdStr.isEmpty()) {
                response.sendRedirect("buyer_dashboard?error=PaymentInvalidParams");
                return;
            }

            int orderId = Integer.parseInt(orderIdStr);

            // Simulation: 95% chance of success for better demonstration
            boolean paymentSuccess = Math.random() < 0.95;

            if (paymentSuccess) {
                // Update payment record
                paymentDAO.updatePaymentStatus(orderId, "COMPLETED");

                // Update order status: PENDING -> ACCEPTED (indicating paid)
                orderDAO.updateOrderStatus(orderId, "ACCEPTED");

                System.out.println("ProcessPaymentServlet: Payment Successful for OrderID=" + orderId);
                response.sendRedirect("my_orders?msg=Order placed and Paid Successfully!");
            } else {
                paymentDAO.updatePaymentStatus(orderId, "FAILED");
                System.out.println("ProcessPaymentServlet: Payment Failed for OrderID=" + orderId);
                response.sendRedirect("my_orders?error=Payment Failed. Please try again later.");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("buyer_dashboard?error=PaymentFormatError");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("buyer_dashboard?error=PaymentProcessingError");
        }
    }
}
