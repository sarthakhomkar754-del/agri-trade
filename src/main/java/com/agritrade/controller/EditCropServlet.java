package com.agritrade.controller;

import com.agritrade.dao.CropDAO;
import com.agritrade.model.Crop;
import com.agritrade.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/edit_crop")
public class EditCropServlet extends HttpServlet {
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

        int cropId = Integer.parseInt(request.getParameter("id"));
        Crop crop = cropDAO.getCropById(cropId);

        if (crop != null && crop.getFarmerId() == user.getId()) {
            request.setAttribute("crop", crop);
            request.getRequestDispatcher("views/edit_crop.jsp").forward(request, response);
        } else {
            response.sendRedirect("farmer_dashboard?error=Unauthorized");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("cropName");
        int qty = Integer.parseInt(request.getParameter("quantity"));
        double price = Double.parseDouble(request.getParameter("price"));
        String date = request.getParameter("harvestDate");
        String category = request.getParameter("category");
        String imageUrl = request.getParameter("imageUrl");

        Crop crop = new Crop();
        crop.setId(id);
        crop.setFarmerId(user.getId());
        crop.setCropName(name);
        crop.setQuantity(qty);
        crop.setPrice(price);
        crop.setHarvestDate(date);
        crop.setCategory(category);
        crop.setImageUrl(imageUrl);

        if (cropDAO.updateCrop(crop)) {
            response.sendRedirect("farmer_dashboard?msg=CropUpdated");
        } else {
            response.sendRedirect("edit_crop?id=" + id + "&error=UpdateFailed");
        }
    }
}
