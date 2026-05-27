-- AGRI TRADE Database Schema (SQLite compatible)

-- 1. Users table (Generic authentication)
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT UNIQUE NOT NULL,
    password TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    role TEXT CHECK(role IN ('ADMIN', 'FARMER', 'BUYER')) NOT NULL,
    status TEXT DEFAULT 'ACTIVE', -- Status: ACTIVE, PENDING, BLOCKED
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 2. Farmers profile table (Extended details)
CREATE TABLE IF NOT EXISTS farmers (
    user_id INTEGER PRIMARY KEY,
    location TEXT NOT NULL,
    contact TEXT NOT NULL,
    farm_details TEXT,
    rating REAL DEFAULT 0.0,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- 3. Buyers profile table (Extended details)
CREATE TABLE IF NOT EXISTS buyers (
    user_id INTEGER PRIMARY KEY,
    location TEXT NOT NULL,
    contact TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- 4. Crops table (Product listings)
CREATE TABLE IF NOT EXISTS crops (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    farmer_id INTEGER NOT NULL,
    crop_name TEXT NOT NULL,
    quantity INTEGER NOT NULL,
    price REAL NOT NULL,
    harvest_date TEXT NOT NULL,
    status TEXT DEFAULT 'AVAILABLE', -- AVAILABLE, SOLD, EXPIRED
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (farmer_id) REFERENCES farmers(user_id) ON DELETE CASCADE
);

-- 5. Orders table (Trade transactions)
CREATE TABLE IF NOT EXISTS orders (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    buyer_id INTEGER NOT NULL,
    crop_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    total_price REAL NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status TEXT DEFAULT 'PENDING', -- Status: PENDING, ACCEPTED, REJECTED, COMPLETED
    FOREIGN KEY (buyer_id) REFERENCES buyers(user_id) ON DELETE CASCADE,
    FOREIGN KEY (crop_id) REFERENCES crops(id) ON DELETE CASCADE
);

-- 6. Payments table (Basic tracking)
CREATE TABLE IF NOT EXISTS payments (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id INTEGER NOT NULL,
    amount REAL NOT NULL,
    payment_method TEXT DEFAULT 'COD', -- COD, ONLINE
    payment_date DATETIME,
    status TEXT DEFAULT 'PENDING', -- PENDING, COMPLETED, FAILED
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE
);

-- 7. Reviews and Ratings
CREATE TABLE IF NOT EXISTS reviews (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id INTEGER NOT NULL,
    farmer_id INTEGER NOT NULL,
    buyer_id INTEGER NOT NULL,
    rating INTEGER CHECK(rating BETWEEN 1 AND 5),
    comment TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (farmer_id) REFERENCES farmers(user_id) ON DELETE CASCADE,
    FOREIGN KEY (buyer_id) REFERENCES buyers(user_id) ON DELETE CASCADE
);

-- Initial Admin Setup (Example)
-- Password: admin123 (hashed in real app, here as placeholder)
-- INSERT INTO users (username, password, email, role, status) VALUES ('admin', 'admin123', 'admin@agritrade.com', 'ADMIN', 'ACTIVE');
