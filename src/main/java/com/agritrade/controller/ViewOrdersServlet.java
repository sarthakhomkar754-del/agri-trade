package com.agritrade.controller;

import com.agritrade.dao.OrderDAO;
import com.agritrade.model.Order;
import com.agritrade.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/view_orders")
public class ViewOrdersServlet extends HttpServlet {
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

        List<Order> orders = orderDAO.getOrdersForFarmer(user.getId());
        request.setAttribute("farmerOrders", orders);
        request.getRequestDispatcher("views/view_orders.jsp").forward(request, response);
    }
}
