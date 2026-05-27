package com.agritrade.dao;

import com.agritrade.config.DBConnection;
import com.agritrade.model.Crop;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CropDAO {

    public CropDAO() {
    }

    private Connection getConnection() {
        return DBConnection.getConnection();
    }

    public boolean addCrop(Crop crop) {
        String sql = "INSERT INTO crops (farmer_id, crop_name, quantity, price, harvest_date, status, category, image_url) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection connection = getConnection();
                PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setInt(1, crop.getFarmerId());
            pstmt.setString(2, crop.getCropName());
            pstmt.setInt(3, crop.getQuantity());
            pstmt.setDouble(4, crop.getPrice());
            pstmt.setString(5, crop.getHarvestDate());
            pstmt.setString(6, crop.getStatus());
            pstmt.setString(7, crop.getCategory() != null ? crop.getCategory() : "Grains");
            pstmt.setString(8, crop.getImageUrl());
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Crop> getAllCrops() {
        List<Crop> crops = new ArrayList<>();
        String sql = "SELECT * FROM crops WHERE status = 'AVAILABLE'";
        try (Connection connection = getConnection();
                Statement stmt = connection.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                crops.add(mapResultSetToCrop(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return crops;
    }

    public List<Crop> getCropsByFarmer(int farmerId) {
        List<Crop> crops = new ArrayList<>();
        String sql = "SELECT * FROM crops WHERE farmer_id = ?";
        try (Connection connection = getConnection();
                PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setInt(1, farmerId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                crops.add(mapResultSetToCrop(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return crops;
    }

    public boolean updateStatus(int cropId, String status) {
        String sql = "UPDATE crops SET status = ? WHERE id = ?";
        try (Connection connection = getConnection();
                PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setString(1, status);
            pstmt.setInt(2, cropId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Crop getCropById(int id) {
        String sql = "SELECT * FROM crops WHERE id = ?";
        try (Connection connection = getConnection();
                PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return mapResultSetToCrop(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean updateCrop(Crop crop) {
        String sql = "UPDATE crops SET crop_name = ?, quantity = ?, price = ?, harvest_date = ?, category = ?, image_url = ? WHERE id = ? AND farmer_id = ?";
        try (Connection connection = getConnection();
                PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setString(1, crop.getCropName());
            pstmt.setInt(2, crop.getQuantity());
            pstmt.setDouble(3, crop.getPrice());
            pstmt.setString(4, crop.getHarvestDate());
            pstmt.setString(5, crop.getCategory());
            pstmt.setString(6, crop.getImageUrl());
            pstmt.setInt(7, crop.getId());
            pstmt.setInt(8, crop.getFarmerId());
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteCrop(int id, int farmerId) {
        String sql = "DELETE FROM crops WHERE id = ? AND farmer_id = ?";
        try (Connection connection = getConnection();
                PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            pstmt.setInt(2, farmerId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Crop> searchCrops(String name, String location, String category, Double maxPrice) {
        List<Crop> crops = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
                "SELECT c.*, f.location FROM crops c LEFT JOIN farmers f ON c.farmer_id = f.user_id " +
                        "WHERE c.status = 'AVAILABLE' ");

        if (name != null && !name.isEmpty())
            sql.append("AND c.crop_name LIKE ? ");
        if (location != null && !location.isEmpty())
            sql.append("AND f.location LIKE ? ");
        if (category != null && !category.isEmpty())
            sql.append("AND c.category = ? ");
        if (maxPrice != null)
            sql.append("AND c.price <= ? ");

        try (Connection connection = getConnection();
                PreparedStatement pstmt = connection.prepareStatement(sql.toString())) {
            int paramIndex = 1;
            if (name != null && !name.isEmpty())
                pstmt.setString(paramIndex++, "%" + name + "%");
            if (location != null && !location.isEmpty())
                pstmt.setString(paramIndex++, "%" + location + "%");
            if (category != null && !category.isEmpty())
                pstmt.setString(paramIndex++, category);
            if (maxPrice != null)
                pstmt.setDouble(paramIndex++, maxPrice);

            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                crops.add(mapResultSetToCrop(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return crops;
    }

    private Crop mapResultSetToCrop(ResultSet rs) throws SQLException {
        Crop crop = new Crop();
        crop.setId(rs.getInt("id"));
        crop.setFarmerId(rs.getInt("farmer_id"));
        crop.setCropName(rs.getString("crop_name"));
        crop.setQuantity(rs.getInt("quantity"));
        crop.setPrice(rs.getDouble("price"));
        crop.setHarvestDate(rs.getString("harvest_date"));
        crop.setStatus(rs.getString("status"));
        crop.setCategory(rs.getString("category"));
        crop.setCreatedAt(rs.getTimestamp("created_at"));
        crop.setImageUrl(rs.getString("image_url"));
        return crop;
    }
}
