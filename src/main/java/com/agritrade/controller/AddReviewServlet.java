package com.agritrade.controller;

import com.agritrade.dao.OrderDAO;
import com.agritrade.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/add_review")
public class AddReviewServlet extends HttpServlet {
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
            int orderId = Integer.parseInt(request.getParameter("orderId"));
            int farmerId = Integer.parseInt(request.getParameter("farmerId"));
            int rating = Integer.parseInt(request.getParameter("rating"));
            String comment = request.getParameter("comment");

            if (orderDAO.addReview(orderId, farmerId, user.getId(), rating, comment)) {
                // Also mark order as COMPLETED if it wasn't already
                orderDAO.updateOrderStatus(orderId, "COMPLETED");
                response.sendRedirect("my_orders?msg=ReviewAdded");
            } else {
                response.sendRedirect("my_orders?error=ReviewFailed");
            }
        } catch (Exception e) {
            response.sendRedirect("my_orders?error=ReviewException");
        }
    }
}
