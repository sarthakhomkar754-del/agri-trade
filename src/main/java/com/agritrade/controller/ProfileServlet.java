package com.agritrade.controller;

import com.agritrade.dao.UserDAO;
import com.agritrade.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login");
            return;
        }

        // Fetch full profile details from DB
        User fullProfile = userDAO.getUserProfile(user.getId(), user.getRole());
        request.setAttribute("profile", fullProfile);
        request.getRequestDispatcher("views/profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User sessionUser = (User) session.getAttribute("user");

        if (sessionUser == null) {
            response.sendRedirect("login");
            return;
        }

        String email = request.getParameter("email");
        String location = request.getParameter("location");
        String contact = request.getParameter("contact");

        User updatedUser = new User();
        updatedUser.setId(sessionUser.getId());
        updatedUser.setRole(sessionUser.getRole());
        updatedUser.setEmail(email);
        updatedUser.setLocation(location);
        updatedUser.setContact(contact);

        if ("FARMER".equals(sessionUser.getRole())) {
            updatedUser.setFarmDetails(request.getParameter("farmDetails"));
        }

        if (userDAO.updateProfile(updatedUser)) {
            // Update session user with new basic info
            sessionUser.setEmail(email);
            response.sendRedirect("profile?msg=ProfileUpdated");
        } else {
            response.sendRedirect("profile?error=UpdateFailed");
        }
    }
}
