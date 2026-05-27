package com.agritrade.controller;

import com.agritrade.dao.OrderDAO;
import com.agritrade.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/update_order_status")
public class UpdateOrderStatusServlet extends HttpServlet {
    private OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"FARMER".equals(user.getRole())) {
            response.sendRedirect("login");
            return;
        }

        try {
            int orderId = Integer.parseInt(request.getParameter("id"));
            String status = request.getParameter("status"); // ACCEPTED or REJECTED

            if ("ACCEPTED".equals(status) || "REJECTED".equals(status)) {
                orderDAO.updateOrderStatus(orderId, status);
                response.sendRedirect("view_orders?msg=StatusUpdated");
            } else {
                response.sendRedirect("view_orders?error=InvalidStatus");
            }
        } catch (Exception e) {
            response.sendRedirect("view_orders?error=Exception");
        }
    }
}
