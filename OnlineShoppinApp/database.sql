-- ==========================================================
-- Flipkart Clone Database Schema (MySQL 8.0+)
-- Full Stack Development 2 (FSD 2) Online Shopping Project
-- ==========================================================

DROP DATABASE IF EXISTS flipkart_db;
CREATE DATABASE flipkart_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE flipkart_db;

-- 1. Users Table
CREATE TABLE users (
    id INT AUTONT_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    city VARCHAR(100) DEFAULT 'Bangalore',
    pincode VARCHAR(10) DEFAULT '560001',
    role VARCHAR(20) DEFAULT 'USER', -- 'USER' or 'ADMIN'
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Categories Table
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(100) NOT NULL UNIQUE,
    icon VARCHAR(50),
    display_order INT DEFAULT 0
);

-- 3. Products Table
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    category VARCHAR(100) NOT NULL,
    brand VARCHAR(100),
    price DECIMAL(10, 2) NOT NULL,
    original_price DECIMAL(10, 2) NOT NULL,
    discount_percent INT DEFAULT 0,
    rating DECIMAL(2, 1) DEFAULT 4.2,
    review_count INT DEFAULT 150,
    stock INT DEFAULT 50,
    image_url TEXT NOT NULL,
    is_assured BOOLEAN DEFAULT TRUE,
    is_featured BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 4. Cart Table
CREATE TABLE cart (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    UNIQUE KEY uq_user_product (user_id, product_id)
);

-- 5. Orders Table
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_number VARCHAR(50) NOT NULL UNIQUE,
    user_id INT NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    discount_amount DECIMAL(10, 2) DEFAULT 0.00,
    delivery_charge DECIMAL(10, 2) DEFAULT 0.00,
    payment_method VARCHAR(50) DEFAULT 'COD', -- 'UPI', 'CARD', 'NET_BANKING', 'COD'
    payment_status VARCHAR(50) DEFAULT 'SUCCESS',
    shipping_address TEXT NOT NULL,
    status VARCHAR(50) DEFAULT 'PLACED', -- 'PLACED', 'PACKED', 'SHIPPED', 'DELIVERED', 'CANCELLED'
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- 6. Order Items Table
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    product_image TEXT,
    unit_price DECIMAL(10, 2) NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE
);

-- 7. Reviews Table
CREATE TABLE reviews (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    user_name VARCHAR(100) NOT NULL,
    rating INT DEFAULT 5,
    title VARCHAR(150),
    comment TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

-- ==========================================================
-- SEED DATA
-- ==========================================================

-- Insert Users (Passwords are hashed or plaintext fallback 'admin123' / 'user123')
INSERT INTO users (name, email, password, phone, address, city, pincode, role) VALUES
('Admin Flipkart', 'admin@flipkart.com', 'admin123', '9876543210', 'Flipkart Internet Pvt Ltd, Outer Ring Road', 'Bangalore', '560103', 'ADMIN'),
('Rahul Sharma', 'rahul@gmail.com', 'user123', '9898989898', 'Flat 402, Green Glen Layout, Bellandur', 'Bangalore', '560103', 'USER'),
('Priya Patel', 'priya@gmail.com', 'user123', '9765432109', 'B-12 Shanti Nagar, Andheri East', 'Mumbai', '400069', 'USER');

-- Insert Categories
INSERT INTO categories (name, slug, icon, display_order) VALUES
('Top Offers', 'offers', 'fa-percent', 1),
('Mobiles', 'mobiles', 'fa-mobile-screen-button', 2),
('Electronics', 'electronics', 'fa-laptop', 3),
('TVs & Appliances', 'appliances', 'fa-tv', 4),
('Fashion', 'fashion', 'fa-shirt', 5),
('Beauty & Personal', 'beauty', 'fa-heart', 6),
('Home & Kitchen', 'home', 'fa-couch', 7),
('Grocery', 'grocery', 'fa-basket-shopping', 8);

-- Insert Authentic Flipkart Products
INSERT INTO products (name, description, category, brand, price, original_price, discount_percent, rating, review_count, stock, image_url, is_assured, is_featured) VALUES
-- Mobiles
('Apple iPhone 15 (Blue, 128 GB)', '128 GB ROM | 15.49 cm (6.1 inch) Super Retina XDR Display | 48MP + 12MP Dual Camera | Dynamic Island, A16 Bionic Chip.', 'Mobiles', 'Apple', 69999.00, 79900.00, 12, 4.6, 28450, 45, 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=600&auto=format&fit=crop&q=80', TRUE, TRUE),
('Samsung Galaxy S24 5G (Onyx Black, 256 GB)', '8 GB RAM | 256 GB ROM | Dynamic AMOLED 2X Display | 50MP AI Triple Camera | Snapdragon 8 Gen 3 Processor | 4000 mAh Battery.', 'Mobiles', 'Samsung', 74999.00, 89999.00, 16, 4.5, 14200, 30, 'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?w=600&auto=format&fit=crop&q=80', TRUE, TRUE),
('OnePlus 12R (Iron Gray, 256 GB)', '16 GB RAM | 256 GB ROM | 6.78 inch AMOLED 120Hz ProXDR | 50MP Sony IMX890 Camera | 100W SUPERVOOC Fast Charge.', 'Mobiles', 'OnePlus', 42999.00, 45999.00, 6, 4.5, 9820, 50, 'https://images.unsplash.com/photo-1598327105666-5b89351aff97?w=600&auto=format&fit=crop&q=80', TRUE, TRUE),
('Realme 12 Pro+ 5G (Submarine Blue, 128 GB)', '8 GB RAM | 128 GB ROM | 64MP Periscope Portrait Camera | Luxury Watch Design | 120Hz Curved Vision OLED.', 'Mobiles', 'Realme', 29999.00, 34999.00, 14, 4.4, 7650, 60, 'https://images.unsplash.com/photo-1580910051074-3eb694886505?w=600&auto=format&fit=crop&q=80', TRUE, FALSE),

-- Electronics & Laptops
('Apple MacBook Air M2 - (8 GB/256 GB SSD/macOS Monterey)', '13.6 inch Liquid Retina Display | Apple M2 Chip with 8-Core CPU & 8-Core GPU | 18 Hours Battery Life | Space Grey, 1.24 kg.', 'Electronics', 'Apple', 89990.00, 114900.00, 21, 4.8, 18900, 25, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600&auto=format&fit=crop&q=80', TRUE, TRUE),
('Sony WH-1000XM5 Wireless Active Noise Cancelling Headphones', 'Industry Leading Noise Cancellation | 30 Hrs Battery | Multipoint Connection | Touch Control | Integrated Processor V1.', 'Electronics', 'Sony', 26990.00, 34990.00, 22, 4.7, 8540, 40, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&auto=format&fit=crop&q=80', TRUE, TRUE),
('boAt Airdopes 141 Bluetooth True Wireless Earbuds', '42H Playtime, Beast Mode for Gaming (80ms Latency), ENx Tech for Clear Calls, ASAP Fast Charge (5 Mins = 75 Mins), IPX4 Water Resistance.', 'Electronics', 'boAt', 1299.00, 4490.00, 71, 4.1, 142500, 150, 'https://images.unsplash.com/photo-1590658268037-6bf12165a8df?w=600&auto=format&fit=crop&q=80', TRUE, TRUE),
('HP Pavilion Gaming 15.6" FHD Laptop', 'AMD Ryzen 5 5600H | 16GB DDR4 RAM | 512GB SSD | NVIDIA GeForce GTX 1650 4GB | 144Hz IPS Anti-Glare | Backlit Keyboard.', 'Electronics', 'HP', 52990.00, 68900.00, 23, 4.4, 6210, 20, 'https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?w=600&auto=format&fit=crop&q=80', TRUE, FALSE),

-- TVs & Appliances
('LG 55" (139 cm) 4K Ultra HD Smart OLED TV', '4K Ultra HD 120Hz | Dolby Vision IQ & Dolby Atmos | α9 Gen6 AI 4K Processor | Magic Remote | WebOS 23 Smart Platform.', 'TVs & Appliances', 'LG', 104990.00, 179990.00, 41, 4.8, 3420, 15, 'https://images.unsplash.com/photo-1593359677879-a4bb92f829d1?w=600&auto=format&fit=crop&q=80', TRUE, TRUE),
('Samsung 253 L 3 Star Frost Free Double Door Refrigerator', 'Digital Inverter Compressor | MoistFresh Zone | Toughened Glass Shelves | Stabilizer Free Operation | Elegant Inox.', 'TVs & Appliances', 'Samsung', 24490.00, 31990.00, 23, 4.4, 11200, 18, 'https://images.unsplash.com/photo-1571175443880-49e1d25b2bc5?w=600&auto=format&fit=crop&q=80', TRUE, FALSE),
('IFB 7 Kg 5 Star Fully Automatic Front Load Washing Machine', 'AI Driven Powered Wash | 2X Steam Cycle | Power Steam | 1000 RPM Max Spin | Aqua Energie Filter | Crescent Moon Drum.', 'TVs & Appliances', 'IFB', 28990.00, 36990.00, 21, 4.3, 5830, 22, 'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=600&auto=format&fit=crop&q=80', TRUE, FALSE),

-- Fashion
('Levi\'s Men\'s 511 Slim Fit Jeans', 'Classic Mid Rise Zip Fly Slim Fit Stretch Denim | 98% Cotton 2% Elastane | Premium Dark Indigo Fade | Machine Washable.', 'Fashion', 'Levi\'s', 1999.00, 3999.00, 50, 4.3, 21500, 80, 'https://images.unsplash.com/photo-1542272604-780c96856592?w=600&auto=format&fit=crop&q=80', TRUE, TRUE),
('Allen Solly Men Regular Fit Solid Spread Collar Formal Shirt', '100% Breathable Combed Cotton | Wrinkle Resistant Finish | Soft Pearlized Buttons | Crisp Professional Skyline Blue.', 'Fashion', 'Allen Solly', 1199.00, 2299.00, 47, 4.2, 14200, 100, 'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=600&auto=format&fit=crop&q=80', TRUE, TRUE),
('Puma Smash V2 Sneakers For Men (White & Navy)', 'Durable Suede Leather Upper | Cushioned SoftFoam+ Sockliner | Rubber Outsole For High Traction | Classic Streetwear Icon.', 'Fashion', 'Puma', 2499.00, 4999.00, 50, 4.4, 38900, 65, 'https://images.unsplash.com/photo-1549298916-b41d501d3772?w=600&auto=format&fit=crop&q=80', TRUE, TRUE),
('Fastrack Limitless FS1 Pro Smartwatch with 1.96" AMOLED', 'Always On Display | SingleSync BT Calling | NitroFast 10 Min Charge | 110+ Sports Modes | 200+ Watch Faces | Carbon Black.', 'Fashion', 'Fastrack', 2799.00, 7995.00, 64, 4.2, 45100, 90, 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&auto=format&fit=crop&q=80', TRUE, TRUE),

-- Home & Kitchen
('Philips Air Fryer HD9200/90 with Rapid Air Technology', 'Uses Up To 90% Less Fat | 4.1L Capacity | 1400W Fast Cooking | Dishwasher Safe QuickClean Basket | NutriU App Compatible.', 'Home & Kitchen', 'Philips', 5999.00, 9995.00, 40, 4.5, 16800, 35, 'https://images.unsplash.com/photo-1585515320310-259814833e62?w=600&auto=format&fit=crop&q=80', TRUE, TRUE),
('Pigeon by Stovekraft 1.5 L Stainless Steel Electric Kettle', '1500 Watt Fast Boiling | Automatic Shut Off | Boil Dry Protection | 360-Degree Swivel Base | Cool Touch Ergonomic Handle.', 'Home & Kitchen', 'Pigeon', 699.00, 1295.00, 46, 4.2, 89500, 120, 'https://images.unsplash.com/photo-1574269909862-7e1d70bb8078?w=600&auto=format&fit=crop&q=80', TRUE, TRUE),
('Sleepyhead Flip - Dual Sided High Density Foam Mattress', '6-inch Queen Size (78x60) | Dual Comfort (Soft on One Side, Firm on Other) | 100% Breathable Fabric | 5 Years Warranty.', 'Home & Kitchen', 'Sleepyhead', 8499.00, 13999.00, 39, 4.4, 8200, 20, 'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=600&auto=format&fit=crop&q=80', TRUE, FALSE),

-- Beauty & Personal Care
('Philips All-in-One Trimmer Series 3000 (9 tools for face & hair)', 'Self-Sharpening Stainless Steel Blades | 60 Mins Cordless Runtime | Rinseable Attachments | Ergonomic Textured Grip.', 'Beauty & Personal', 'Philips', 1499.00, 2195.00, 31, 4.3, 42100, 75, 'https://images.unsplash.com/photo-1621607512214-68297480165e?w=600&auto=format&fit=crop&q=80', TRUE, TRUE),
('The Derma Co 10% Niacinamide Face Serum with Zinc (30ml)', 'For Acne Marks & Spot Correction | Dermatologically Tested | Fragrance-Free | Evens Skin Tone and Refines Skin Texture.', 'Beauty & Personal', 'The Derma Co', 499.00, 599.00, 16, 4.4, 28900, 110, 'https://images.unsplash.com/photo-1608248597359-2532724497a7?w=600&auto=format&fit=crop&q=80', TRUE, FALSE);

-- Sample Reviews
INSERT INTO reviews (product_id, user_name, rating, title, comment) VALUES
(1, 'Rahul S.', 5, 'Superb Performance!', 'The Dynamic Island and camera quality are top notch. Battery lasts a full day easily.'),
(1, 'Amit Verma', 4, 'Great build quality', 'Very smooth experience. Value for money during Flipkart Big Billion Days!'),
(5, 'Sneha Rao', 5, 'Best Laptop for Students & Pros', 'M2 battery life is unbelievable, 16 hours without charger. Highly recommended!'),
(7, 'Vikram Singh', 4, 'Good Bass and Battery', 'Super compact case, punchy bass, connects immediately. Worth every rupee.');
