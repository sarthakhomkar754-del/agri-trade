package com.agritrade.controller;

import com.agritrade.dao.OrderDAO;
import com.agritrade.dao.UserDAO;
import com.agritrade.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin_dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private OrderDAO orderDAO = new OrderDAO();
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect("login");
            return;
        }

        request.setAttribute("totalOrders", orderDAO.getTotalOrders());
        request.setAttribute("totalRevenue", orderDAO.getTotalRevenue());
        request.setAttribute("allUsers", userDAO.getAllUsers());
        request.setAttribute("allOrders", orderDAO.getAllOrders());
        
        request.getRequestDispatcher("views/admin_dashboard.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User admin = (User) session.getAttribute("user");

        if (admin == null || !"ADMIN".equals(admin.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        String action = request.getParameter("action");
        int userId = Integer.parseInt(request.getParameter("userId"));

        if ("block".equals(action)) {
            userDAO.updateStatus(userId, "BLOCKED");
        } else if ("unblock".equals(action)) {
            userDAO.updateStatus(userId, "ACTIVE");
        } else if ("delete".equals(action)) {
            userDAO.deleteUser(userId);
        }

        response.sendRedirect("admin_dashboard");
    }
}
