package com.agritrade.controller;

import com.agritrade.dao.OrderDAO;
import com.agritrade.dao.PaymentDAO;
import com.agritrade.model.Payment;
import com.agritrade.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/payment_gateway")
public class PaymentGatewayServlet extends HttpServlet {
    private PaymentDAO paymentDAO = new PaymentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"BUYER".equals(user.getRole())) {
            response.sendRedirect("login");
            return;
        }

        try {
            String orderIdStr = request.getParameter("orderId");
            if (orderIdStr == null) {
                response.sendRedirect("buyer_dashboard?error=MissingOrder");
                return;
            }

            int orderId = Integer.parseInt(orderIdStr);
            Payment payment = paymentDAO.getPaymentByOrderId(orderId);

            if (payment == null) {
                response.sendRedirect("buyer_dashboard?error=PaymentNotFound");
                return;
            }

            request.setAttribute("amount", payment.getAmount());
            request.getRequestDispatcher("/views/payment_gateway.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("buyer_dashboard?error=PaymentGatewayError");
        }
    }
}
