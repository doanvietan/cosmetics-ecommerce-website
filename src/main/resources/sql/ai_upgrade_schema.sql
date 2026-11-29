-- AI Upgrade Schema for TheFace Cosmetics
-- Run this script on the 'dacs2' database

USE dacs2;

-- 1. skin_profiles
CREATE TABLE IF NOT EXISTS skin_profiles (
    profile_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    skin_type ENUM('da_dau', 'da_kho', 'da_thuong', 'da_hon_hop', 'da_nhay_cam') NOT NULL,
    skin_concerns VARCHAR(500),
    age_range ENUM('under_18', '18_25', '26_35', '36_45', 'over_45'),
    budget_range ENUM('low', 'medium', 'high', 'premium'),
    allergies VARCHAR(500),
    preferences VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- 2. product_attributes
CREATE TABLE IF NOT EXISTS product_attributes (
    attribute_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL UNIQUE,
    skin_types VARCHAR(200),
    skin_concerns VARCHAR(500),
    ingredients TEXT,
    ingredient_keywords VARCHAR(500),
    usage_instructions TEXT,
    age_suitable VARCHAR(200),
    brand VARCHAR(100),
    origin_country VARCHAR(100),
    product_type ENUM('cleanser','toner','serum','moisturizer','sunscreen',
                      'mask','makeup_base','lipstick','eyeshadow','mascara',
                      'blush','foundation','concealer','tool','other'),
    tags VARCHAR(500),
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

-- 3. user_behaviors
CREATE TABLE IF NOT EXISTS user_behaviors (
    behavior_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    behavior_type ENUM('view', 'add_to_cart', 'purchase', 'review', 'search', 'wishlist') NOT NULL,
    behavior_value VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE,
    INDEX idx_user_behavior (user_id, behavior_type),
    INDEX idx_product_behavior (product_id, behavior_type)
);

-- 4. ai_chat_history
CREATE TABLE IF NOT EXISTS ai_chat_history (
    chat_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    session_id VARCHAR(100) NOT NULL,
    message_role ENUM('user', 'assistant') NOT NULL,
    message_content TEXT NOT NULL,
    recommended_products VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_session (session_id)
);

-- 5. recommendations_log
CREATE TABLE IF NOT EXISTS recommendations_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    recommendation_type ENUM('content_based', 'collaborative', 'hybrid', 'chatbot') NOT NULL,
    recommended_product_ids VARCHAR(500),
    context VARCHAR(255),
    clicked_product_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- 6. wishlists
CREATE TABLE IF NOT EXISTS wishlists (
    wishlist_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uk_wishlist (user_id, product_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

-- 7. Alter products table
ALTER TABLE products
    ADD COLUMN IF NOT EXISTS product_brand VARCHAR(100) AFTER product_image,
    ADD COLUMN IF NOT EXISTS product_origin VARCHAR(100) AFTER product_brand,
    ADD COLUMN IF NOT EXISTS discount_percent INT DEFAULT 0 AFTER product_origin,
    ADD COLUMN IF NOT EXISTS is_active BOOLEAN DEFAULT TRUE AFTER discount_percent;
