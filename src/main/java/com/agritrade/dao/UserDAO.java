package com.agritrade.dao;

import com.agritrade.config.DBConnection;
import com.agritrade.model.User;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDAO {

    public UserDAO() {
    }

    private Connection getConnection() {
        return DBConnection.getConnection();
    }

    public boolean registerUser(User user) {
        String sql = "INSERT INTO users (username, password, email, role, status) VALUES (?, ?, ?, ?, ?)";
        try (Connection connection = getConnection();
                PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setString(1, user.getUsername());
            pstmt.setString(2, user.getPassword());
            pstmt.setString(3, user.getEmail());
            pstmt.setString(4, user.getRole());
            pstmt.setString(5, user.getStatus());
            int result = pstmt.executeUpdate();
            return result > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public User validateUser(String username, String password) {
        String sql = "SELECT * FROM users WHERE username = ? AND password = ?";
        try (Connection connection = getConnection();
                PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setString(1, username);
            pstmt.setString(2, password);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setRole(rs.getString("role"));
                user.setStatus(rs.getString("status"));
                return user;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean updateStatus(int userId, String status) {
        String sql = "UPDATE users SET status = ? WHERE id = ?";
        try (Connection connection = getConnection();
                PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setString(1, status);
            pstmt.setInt(2, userId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public User getUserProfile(int userId, String role) {
        String sql = "";
        if ("FARMER".equals(role)) {
            sql = "SELECT u.*, f.location, f.contact, f.farm_details FROM users u LEFT JOIN farmers f ON u.id = f.user_id WHERE u.id = ?";
        } else if ("BUYER".equals(role)) {
            sql = "SELECT u.*, b.location, b.contact FROM users u LEFT JOIN buyers b ON u.id = b.user_id WHERE u.id = ?";
        } else {
            sql = "SELECT * FROM users WHERE id = ?";
        }

        try (Connection connection = getConnection();
                PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setRole(rs.getString("role"));
                user.setStatus(rs.getString("status"));
                if ("FARMER".equals(role) || "BUYER".equals(role)) {
                    user.setLocation(rs.getString("location"));
                    user.setContact(rs.getString("contact"));
                    if ("FARMER".equals(role)) {
                        user.setFarmDetails(rs.getString("farm_details"));
                    }
                }
                return user;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean updateProfile(User user) {
        String updateUsers = "UPDATE users SET email = ? WHERE id = ?";
        String updateRoleTable = "";
        Connection connection = null;

        try {
            connection = getConnection();
            connection.setAutoCommit(false);

            try (PreparedStatement pstmt = connection.prepareStatement(updateUsers)) {
                pstmt.setString(1, user.getEmail());
                pstmt.setInt(2, user.getId());
                pstmt.executeUpdate();
            }

            if ("FARMER".equals(user.getRole())) {
                updateRoleTable = "INSERT INTO farmers (user_id, location, contact, farm_details) VALUES (?, ?, ?, ?) "
                        +
                        "ON CONFLICT(user_id) DO UPDATE SET location=excluded.location, contact=excluded.contact, farm_details=excluded.farm_details";
                try (PreparedStatement pstmt = connection.prepareStatement(updateRoleTable)) {
                    pstmt.setInt(1, user.getId());
                    pstmt.setString(2, user.getLocation());
                    pstmt.setString(3, user.getContact());
                    pstmt.setString(4, user.getFarmDetails());
                    pstmt.executeUpdate();
                }
            } else if ("BUYER".equals(user.getRole())) {
                updateRoleTable = "INSERT INTO buyers (user_id, location, contact) VALUES (?, ?, ?) " +
                        "ON CONFLICT(user_id) DO UPDATE SET location=excluded.location, contact=excluded.contact";
                try (PreparedStatement pstmt = connection.prepareStatement(updateRoleTable)) {
                    pstmt.setInt(1, user.getId());
                    pstmt.setString(2, user.getLocation());
                    pstmt.setString(3, user.getContact());
                    pstmt.executeUpdate();
                }
            }

            connection.commit();
            return true;
        } catch (SQLException e) {
            if (connection != null) {
                try {
                    connection.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            e.printStackTrace();
            return false;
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

    public java.util.List<User> getAllUsers() {
        java.util.List<User> users = new java.util.ArrayList<>();
        String sql = "SELECT * FROM users WHERE role != 'ADMIN'";
        try (Connection connection = getConnection();
                java.sql.Statement stmt = connection.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setRole(rs.getString("role"));
                user.setStatus(rs.getString("status"));
                user.setCreated_at(rs.getTimestamp("created_at"));
                users.add(user);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return users;
    }

    public boolean deleteUser(int userId) {
        String sql = "DELETE FROM users WHERE id = ?";
        try (Connection connection = getConnection();
                PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setInt(1, userId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
