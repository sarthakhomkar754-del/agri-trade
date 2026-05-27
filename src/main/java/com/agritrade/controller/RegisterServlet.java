package com.agritrade.controller;

import com.agritrade.dao.UserDAO;
import com.agritrade.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("views/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String email = request.getParameter("email");
        String role = request.getParameter("role");

        User user = new User();
        user.setUsername(username);
        user.setPassword(password); // Should hash it!
        user.setEmail(email);
        user.setRole(role);
        user.setStatus("ACTIVE"); // Default for now

        if (userDAO.registerUser(user)) {
            response.sendRedirect("login?msg=RegisteredSuccessfully");
        } else {
            response.sendRedirect("register?error=RegistrationFailed");
        }
    }
}
