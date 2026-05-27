package com.agritrade.controller;

import com.agritrade.dao.CropDAO;
import com.agritrade.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/delete_crop")
public class DeleteCropServlet extends HttpServlet {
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

        try {
            int cropId = Integer.parseInt(request.getParameter("id"));
            if (cropDAO.deleteCrop(cropId, user.getId())) {
                response.sendRedirect("farmer_dashboard?msg=CropDeleted");
            } else {
                response.sendRedirect("farmer_dashboard?error=DeleteFailed");
            }
        } catch (Exception e) {
            response.sendRedirect("farmer_dashboard?error=InvalidId");
        }
    }
}
