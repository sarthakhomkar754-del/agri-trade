package com.agritrade.controller;

import com.agritrade.dao.CropDAO;
import com.agritrade.model.Crop;
import com.agritrade.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/add_crop")
public class AddCropServlet extends HttpServlet {
    private CropDAO cropDAO = new CropDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null || !"FARMER".equals(user.getRole())) {
            response.sendRedirect("login");
            return;
        }
        request.getRequestDispatcher("views/add_crop.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        String name = request.getParameter("cropName");
        int qty = Integer.parseInt(request.getParameter("quantity"));
        double price = Double.parseDouble(request.getParameter("price"));
        String date = request.getParameter("harvestDate");
        String category = request.getParameter("category");
        String imageUrl = request.getParameter("imageUrl");

        Crop crop = new Crop();
        crop.setFarmerId(user.getId());
        crop.setCropName(name);
        crop.setQuantity(qty);
        crop.setPrice(price);
        crop.setHarvestDate(date);
        crop.setCategory(category);
        crop.setImageUrl(imageUrl);
        crop.setStatus("AVAILABLE");

        if (cropDAO.addCrop(crop)) {
            response.sendRedirect("farmer_dashboard?msg=CropAdded");
        } else {
            response.sendRedirect("add_crop?error=FailedToAdd");
        }
    }
}
