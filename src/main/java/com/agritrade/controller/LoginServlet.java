package com.agritrade.controller;

import com.agritrade.dao.UserDAO;
import com.agritrade.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("views/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password"); // In real app, hash this before comparing!

        User user = userDAO.validateUser(username, password);
        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            // Role-based redirection
            switch (user.getRole()) {
                case "ADMIN":
                    response.sendRedirect("admin_dashboard");
                    break;
                case "FARMER":
                    response.sendRedirect("farmer_dashboard");
                    break;
                case "BUYER":
                    response.sendRedirect("buyer_dashboard");
                    break;
                default:
                    response.sendRedirect("login?error=invalid_role");
            }
        } else {
            response.sendRedirect("login?error=invalid_credentials");
        }
    }
}
