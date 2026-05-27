package com.agritrade.dao;

import com.agritrade.config.DBConnection;
import com.agritrade.model.Order;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    public OrderDAO() {
    }

    private Connection getConnection() {
        return DBConnection.getConnection();
    }

    public int placeOrder(Order order) {
        String insertOrderSql = "INSERT INTO orders (buyer_id, crop_id, quantity, total_price, shipping_address, status) VALUES (?, ?, ?, ?, ?, ?)";
        String updateCropSql = "UPDATE crops SET quantity = quantity - ? WHERE id = ? AND quantity >= ?";
        Connection connection = null;
        try {
            connection = getConnection();
            connection.setAutoCommit(false);

            int orderId = -1;
            try (PreparedStatement pstmt = connection.prepareStatement(insertOrderSql,
                    Statement.RETURN_GENERATED_KEYS)) {
                pstmt.setInt(1, order.getBuyerId());
                pstmt.setInt(2, order.getCropId());
                pstmt.setInt(3, order.getQuantity());
                pstmt.setDouble(4, order.getTotalPrice());
                pstmt.setString(5,
                        order.getShippingAddress() != null ? order.getShippingAddress() : "Standard Delivery");
                pstmt.setString(6, "PENDING");
                pstmt.executeUpdate();

                ResultSet rs = pstmt.getGeneratedKeys();
                if (rs.next()) {
                    orderId = rs.getInt(1);
                }
            }

            try (PreparedStatement pstmt = connection.prepareStatement(updateCropSql)) {
                pstmt.setInt(1, order.getQuantity());
                pstmt.setInt(2, order.getCropId());
                pstmt.setInt(3, order.getQuantity());
                if (pstmt.executeUpdate() == 0) {
                    throw new SQLException("Insufficient stock or invalid crop ID");
                }
            }

            connection.commit();
            return orderId;
        } catch (SQLException e) {
            System.err.println("CRITICAL: placeOrder failed!");
            System.err.println("Error Message: " + e.getMessage());
            System.err.println("SQL State: " + e.getSQLState());
            e.printStackTrace();
            if (connection != null) {
                try {
                    connection.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            return -1;
        } finally {
            if (connection != null) {
                try {
                    connection.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    public List<Order> getOrdersByBuyer(int buyerId) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, c.crop_name, c.farmer_id, u.username as farmer_name, f.contact as farmer_contact " +
                "FROM orders o JOIN crops c ON o.crop_id = c.id " +
                "JOIN users u ON c.farmer_id = u.id " +
                "LEFT JOIN farmers f ON c.farmer_id = f.user_id " +
                "WHERE o.buyer_id = ?";
        try (Connection connection = getConnection();
                PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setInt(1, buyerId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getInt("id"));
                o.setCropId(rs.getInt("crop_id"));
                o.setFarmerId(rs.getInt("farmer_id"));
                o.setCropName(rs.getString("crop_name"));
                String contact = rs.getString("farmer_contact");
                o.setFarmerName(rs.getString("farmer_name") + (contact != null ? " (" + contact + ")" : ""));
                o.setQuantity(rs.getInt("quantity"));
                o.setTotalPrice(rs.getDouble("total_price"));
                o.setStatus(rs.getString("status"));
                o.setOrderDate(rs.getTimestamp("order_date"));
                orders.add(o);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    public List<Order> getOrdersForFarmer(int farmerId) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, c.crop_name, u.username as buyer_name, b.contact as buyer_contact FROM orders o " +
                "JOIN crops c ON o.crop_id = c.id " +
                "JOIN users u ON o.buyer_id = u.id " +
                "LEFT JOIN buyers b ON o.buyer_id = b.user_id " +
                "WHERE c.farmer_id = ?";
        try (Connection connection = getConnection();
                PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setInt(1, farmerId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getInt("id"));
                o.setCropId(rs.getInt("crop_id"));
                o.setCropName(rs.getString("crop_name"));
                String contact = rs.getString("buyer_contact");
                o.setFarmerName(rs.getString("buyer_name") + (contact != null ? " (" + contact + ")" : ""));
                o.setQuantity(rs.getInt("quantity"));
                o.setTotalPrice(rs.getDouble("total_price"));
                o.setStatus(rs.getString("status"));
                o.setOrderDate(rs.getTimestamp("order_date"));
                orders.add(o);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    public boolean updateOrderStatus(int orderId, String status) {
        String sql = "UPDATE orders SET status = ? " +
                (status.equals("ACCEPTED") ? ", tracking_id = ? " : "") +
                "WHERE id = ?";
        try (Connection connection = getConnection();
                PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setString(1, status);
            if (status.equals("ACCEPTED")) {
                String tracking = "AT-TRK-" + (1000 + (int) (Math.random() * 9000));
                pstmt.setString(2, tracking);
                pstmt.setInt(3, orderId);
            } else {
                pstmt.setInt(2, orderId);
            }
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean addReview(int orderId, int farmerId, int buyerId, int rating, String comment) {
        String sql = "INSERT INTO reviews (order_id, farmer_id, buyer_id, rating, comment) VALUES (?, ?, ?, ?, ?)";
        try (Connection connection = getConnection();
                PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setInt(1, orderId);
            pstmt.setInt(2, farmerId);
            pstmt.setInt(3, buyerId);
            pstmt.setInt(4, rating);
            pstmt.setString(5, comment);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public double getFarmerRating(int farmerId) {
        String sql = "SELECT AVG(rating) as avg_rating FROM reviews WHERE farmer_id = ?";
        try (Connection connection = getConnection();
                PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setInt(1, farmerId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next())
                return rs.getDouble("avg_rating");
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }

    public int getTotalOrders() {
        String sql = "SELECT COUNT(*) FROM orders";
        try (Connection connection = getConnection();
                Statement stmt = connection.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next())
                return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public double getTotalRevenue() {
        String sql = "SELECT SUM(total_price) FROM orders WHERE status = 'COMPLETED'";
        try (Connection connection = getConnection();
                Statement stmt = connection.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next())
                return rs.getDouble(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }

    public List<Order> getAllOrders() {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, c.crop_name, bu.username as buyer_name, fu.username as farmer_name " +
                "FROM orders o " +
                "JOIN crops c ON o.crop_id = c.id " +
                "JOIN users bu ON o.buyer_id = bu.id " +
                "JOIN users fu ON c.farmer_id = fu.id " +
                "ORDER BY o.order_date DESC";
        try (Connection connection = getConnection();
                Statement stmt = connection.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getInt("id"));
                o.setBuyerId(rs.getInt("buyer_id"));
                o.setCropId(rs.getInt("crop_id"));
                o.setCropName(rs.getString("crop_name"));
                o.setFarmerName(rs.getString("farmer_name"));
                // We use farmerName field to store buyer name for admin display or add a new field
                // Actually, let's use the model properly or just repurpose farmerName for display in this context
                o.setShippingAddress(rs.getString("buyer_name")); // Repurposing for easy display
                o.setQuantity(rs.getInt("quantity"));
                o.setTotalPrice(rs.getDouble("total_price"));
                o.setStatus(rs.getString("status"));
                o.setOrderDate(rs.getTimestamp("order_date"));
                orders.add(o);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }
}
