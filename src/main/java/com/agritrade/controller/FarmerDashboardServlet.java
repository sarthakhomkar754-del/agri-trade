package com.agritrade.controller;

import com.agritrade.dao.CropDAO;
import com.agritrade.model.Crop;
import com.agritrade.model.User;
import com.agritrade.dao.OrderDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/farmer_dashboard")
public class FarmerDashboardServlet extends HttpServlet {
    private CropDAO cropDAO = new CropDAO();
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

        List<Crop> myCrops = cropDAO.getCropsByFarmer(user.getId());
        double avgRating = orderDAO.getFarmerRating(user.getId());

        request.setAttribute("myCrops", myCrops);
        request.setAttribute("avgRating", String.format("%.1f", avgRating));
        request.getRequestDispatcher("views/farmer_dashboard.jsp").forward(request, response);
    }
}
