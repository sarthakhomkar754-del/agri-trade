package com.agritrade.controller;

import com.agritrade.dao.CropDAO;
import com.agritrade.model.Crop;
import com.agritrade.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/buyer_dashboard")
public class BuyerDashboardServlet extends HttpServlet {
    private CropDAO cropDAO = new CropDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"BUYER".equals(user.getRole())) {
            response.sendRedirect("login");
            return;
        }

        String query = request.getParameter("query");
        String location = request.getParameter("location");
        String category = request.getParameter("category");
        String maxPriceStr = request.getParameter("maxPrice");
        Double maxPrice = null;
        if (maxPriceStr != null && !maxPriceStr.isEmpty()) {
            try {
                maxPrice = Double.parseDouble(maxPriceStr);
            } catch (Exception e) {
            }
        }

        List<Crop> searchedCrops = cropDAO.searchCrops(query, location, category, maxPrice);
        request.setAttribute("availableCrops", searchedCrops);
        request.getRequestDispatcher("views/buyer_dashboard.jsp").forward(request, response);
    }
}
