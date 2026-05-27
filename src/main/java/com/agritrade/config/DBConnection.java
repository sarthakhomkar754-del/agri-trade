package com.agritrade.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

public class DBConnection {
    private static final String URL = "jdbc:sqlite:agritrade.db";
    private static boolean initialized = false;

    public static Connection getConnection() {
        try {
            Class.forName("org.sqlite.JDBC");
            Connection conn = DriverManager.getConnection(URL);

            // Enable foreign keys for every session/connection
            try (Statement stmt = conn.createStatement()) {
                stmt.execute("PRAGMA foreign_keys = ON;");
            }

            if (!initialized) {
                initializeDatabase(conn);
                initialized = true;
            }
            return conn;
        } catch (ClassNotFoundException | SQLException e) {
            System.err.println("Database connection failed: " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }

    private static synchronized void initializeDatabase(Connection conn) {
        if (initialized)
            return;
        try (Statement stmt = conn.createStatement()) {
            stmt.execute("PRAGMA foreign_keys = ON;");
            System.out.println("SQLite foreign key support enabled.");
            // Users table
            stmt.execute("CREATE TABLE IF NOT EXISTS users ("
                    + "id INTEGER PRIMARY KEY AUTOINCREMENT,"
                    + "username TEXT UNIQUE NOT NULL,"
                    + "password TEXT NOT NULL,"
                    + "email TEXT UNIQUE NOT NULL,"
                    + "role TEXT CHECK(role IN ('ADMIN', 'FARMER', 'BUYER')) NOT NULL,"
                    + "status TEXT DEFAULT 'ACTIVE',"
                    + "created_at DATETIME DEFAULT CURRENT_TIMESTAMP)");

            // Farmers profile table
            stmt.execute("CREATE TABLE IF NOT EXISTS farmers ("
                    + "user_id INTEGER PRIMARY KEY,"
                    + "location TEXT NOT NULL,"
                    + "contact TEXT NOT NULL,"
                    + "farm_details TEXT,"
                    + "rating REAL DEFAULT 0.0,"
                    + "FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE)");

            // Buyers profile table
            stmt.execute("CREATE TABLE IF NOT EXISTS buyers ("
                    + "user_id INTEGER PRIMARY KEY,"
                    + "location TEXT NOT NULL,"
                    + "contact TEXT NOT NULL,"
                    + "FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE)");

            // Crops table
            stmt.execute("CREATE TABLE IF NOT EXISTS crops ("
                    + "id INTEGER PRIMARY KEY AUTOINCREMENT,"
                    + "farmer_id INTEGER NOT NULL,"
                    + "crop_name TEXT NOT NULL,"
                    + "quantity INTEGER NOT NULL,"
                    + "price REAL NOT NULL,"
                    + "harvest_date TEXT NOT NULL,"
                    + "status TEXT DEFAULT 'AVAILABLE',"
                    + "created_at DATETIME DEFAULT CURRENT_TIMESTAMP,"
                    + "FOREIGN KEY (farmer_id) REFERENCES users(id) ON DELETE CASCADE)");

            // Orders table
            stmt.execute("CREATE TABLE IF NOT EXISTS orders ("
                    + "id INTEGER PRIMARY KEY AUTOINCREMENT,"
                    + "buyer_id INTEGER NOT NULL,"
                    + "crop_id INTEGER NOT NULL,"
                    + "quantity INTEGER NOT NULL,"
                    + "total_price REAL NOT NULL,"
                    + "order_date DATETIME DEFAULT CURRENT_TIMESTAMP,"
                    + "status TEXT DEFAULT 'PENDING',"
                    + "FOREIGN KEY (buyer_id) REFERENCES users(id) ON DELETE CASCADE,"
                    + "FOREIGN KEY (crop_id) REFERENCES crops(id) ON DELETE CASCADE)");

            // Payments table
            stmt.execute("CREATE TABLE IF NOT EXISTS payments ("
                    + "id INTEGER PRIMARY KEY AUTOINCREMENT,"
                    + "order_id INTEGER NOT NULL,"
                    + "amount REAL NOT NULL,"
                    + "payment_method TEXT DEFAULT 'COD',"
                    + "payment_date DATETIME,"
                    + "status TEXT DEFAULT 'PENDING',"
                    + "FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE)");

            // Reviews table
            stmt.execute("CREATE TABLE IF NOT EXISTS reviews ("
                    + "id INTEGER PRIMARY KEY AUTOINCREMENT,"
                    + "order_id INTEGER NOT NULL,"
                    + "farmer_id INTEGER NOT NULL,"
                    + "buyer_id INTEGER NOT NULL,"
                    + "rating INTEGER CHECK(rating BETWEEN 1 AND 5),"
                    + "comment TEXT,"
                    + "created_at DATETIME DEFAULT CURRENT_TIMESTAMP,"
                    + "FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,"
                    + "FOREIGN KEY (farmer_id) REFERENCES users(id) ON DELETE CASCADE,"
                    + "FOREIGN KEY (buyer_id) REFERENCES users(id) ON DELETE CASCADE)");

            System.out.println("Database tables initialized successfully.");

            // Migration: Ensure 'status' column exists in orders table (for old DB files)
            try {
                stmt.execute("ALTER TABLE orders ADD COLUMN status TEXT DEFAULT 'PENDING'");
                System.out.println("Migrated 'orders' table: added 'status' column.");
            } catch (SQLException e) {
            }

            // New Migrations for Real-World Features
            try {
                stmt.execute("ALTER TABLE crops ADD COLUMN category TEXT DEFAULT 'Grains'");
                System.out.println("Migrated 'crops' table: added 'category' column.");
            } catch (SQLException e) {
            }

            try {
                stmt.execute("ALTER TABLE crops ADD COLUMN image_url TEXT");
                System.out.println("Migrated 'crops' table: added 'image_url' column.");
            } catch (SQLException e) {
            }

            try {
                stmt.execute("ALTER TABLE orders ADD COLUMN shipping_address TEXT");
                System.out.println("Migrated 'orders' table: added 'shipping_address' column.");
            } catch (SQLException e) {
            }

            try {
                stmt.execute("ALTER TABLE orders ADD COLUMN tracking_id TEXT");
                System.out.println("Migrated 'orders' table: added 'tracking_id' column.");
            } catch (SQLException e) {
            }

        } catch (SQLException e) {
            System.err.println("Failed to initialize database: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
