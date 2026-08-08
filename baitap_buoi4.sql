CREATE DATABASE IF NOT EXISTS db_food_app;
USE db_food_app;


CREATE TABLE IF NOT EXISTS `user` (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS restaurant (
    res_id INT PRIMARY KEY AUTO_INCREMENT,
    res_name VARCHAR(255) NOT NULL,
    image VARCHAR(255),
    `desc` VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS food_type (
    type_id INT PRIMARY KEY AUTO_INCREMENT,
    type_name VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS food (
    food_id INT PRIMARY KEY AUTO_INCREMENT,
    food_name VARCHAR(255) NOT NULL,
    image VARCHAR(255),
    price FLOAT NOT NULL,
    `desc` VARCHAR(255),
    type_id INT,
    FOREIGN KEY (type_id) REFERENCES food_type(type_id) ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS sub_food (
    sub_id INT PRIMARY KEY AUTO_INCREMENT,
    sub_name VARCHAR(255) NOT NULL,
    sub_price FLOAT NOT NULL,
    food_id INT,
    FOREIGN KEY (food_id) REFERENCES food(food_id) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS like_res (
    user_id INT,
    res_id INT,
    date_like DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, res_id),
    FOREIGN KEY (user_id) REFERENCES `user`(user_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (res_id) REFERENCES restaurant(res_id) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS rate_res (
    user_id INT,
    res_id INT,
    amount INT NOT NULL,
    date_rate DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, res_id, date_rate),
    FOREIGN KEY (user_id) REFERENCES `user`(user_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (res_id) REFERENCES restaurant(res_id) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS `order` (
    user_id INT,
    food_id INT,
    amount INT NOT NULL,
    code VARCHAR(255),
    arr_sub_id VARCHAR(255),
    FOREIGN KEY (user_id) REFERENCES `user`(user_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (food_id) REFERENCES food(food_id) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO `user` (full_name, email, password) VALUES
('Nguyễn Văn A', 'nguyenvana@gmail.com', '123456'),
('Trần Thị B', 'tranthib@gmail.com', '123456'),
('Lê Văn C', 'levanc@gmail.com', '123456'),
('Phạm Thị D', 'phamthid@gmail.com', '123456'),
('Hoàng Văn E', 'hoangvane@gmail.com', '123456'),
('Đỗ Thị F', 'dothif@gmail.com', '123456'),
('Vũ Văn G', 'vuvang@gmail.com', '123456'),
('Đặng Văn H (Inactive)', 'inactive_user@gmail.com', '123456');

INSERT INTO restaurant (res_name, image, `desc`) VALUES
('Nhà Hàng Phúc Long', 'phuclong.png', 'Trà và Cà phê'),
('Nhà Hàng Kichi Kichi', 'kichikichi.png', 'Lẩu băng chuyền'),
('Nhà Hàng Gogi House', 'gogi.png', 'Nướng Hàn Quốc'),
('Nhà Hàng KFC', 'kfc.png', 'Gà rán Fastfood'),
('Nhà Hàng Pizza Hut', 'pizzahut.png', 'Pizza chất lượng cao');

INSERT INTO food_type (type_name) VALUES
('Đồ uống'),
('Lẩu'),
('Đồ nướng'),
('Thức ăn nhanh');

INSERT INTO food (food_name, image, price, `desc`, type_id) VALUES
('Trà sữa Oolong', 'oolong.png', 45000, 'Trà sữa đậm vị', 1),
('Lẩu Thái Thập Cẩm', 'lauthai.png', 299000, 'Chua cay hấp dẫn', 2),
('Thịt Ba Chỉ Bò Mỹ', 'bovanchien.png', 150000, 'Tươi ngon', 3),
('Gà Rán Giòn Tan', 'garan.png', 35000, 'Giòn rụm', 4),
('Pizza Hải Sản', 'pizzahaisan.png', 199000, 'Đầy đặn toppings', 4);

INSERT INTO sub_food (sub_name, sub_price, food_id) VALUES
('Thêm Trân Châu', 10000, 1),
('Thêm Thạch Trái Cây', 8000, 1),
('Thêm Tôm Hùm', 50000, 2),
('Thêm Phô Mai', 15000, 5);

INSERT INTO like_res (user_id, res_id, date_like) VALUES
(1, 1, NOW()),
(1, 2, NOW()),
(1, 3, NOW()),
(1, 4, NOW()),
(2, 1, NOW()),
(2, 2, NOW()),
(2, 3, NOW()),
(3, 1, NOW()),
(3, 2, NOW()),
(4, 1, NOW()),
(5, 1, NOW()),
(5, 2, NOW()),
(6, 3, NOW());

INSERT INTO rate_res (user_id, res_id, amount, date_rate) VALUES
(1, 1, 5, NOW()),
(2, 2, 4, NOW()),
(3, 1, 5, NOW()),
(4, 3, 3, NOW()),
(5, 1, 4, NOW());

INSERT INTO `order` (user_id, food_id, amount, code, arr_sub_id) VALUES
(1, 1, 2, 'ORD001', '1,2'),
(1, 3, 1, 'ORD002', NULL),
(1, 5, 3, 'ORD003', '4'),
(2, 2, 1, 'ORD004', '3'),
(2, 4, 5, 'ORD005', NULL),
(3, 1, 1, 'ORD006', '1'),
(4, 5, 2, 'ORD007', '4');



-- Câu 1: Tìm 5 người đã like nhà hàng nhiều nhất
SELECT 
    u.user_id, 
    u.full_name, 
    u.email, 
    COUNT(lr.res_id) AS total_like
FROM `user` u
INNER JOIN like_res lr ON u.user_id = lr.user_id
GROUP BY u.user_id, u.full_name, u.email
ORDER BY total_like DESC
LIMIT 5;

-- Câu 2: Tìm 2 nhà hàng có lượt like nhiều nhất
SELECT 
    r.res_id, 
    r.res_name, 
    COUNT(lr.user_id) AS total_like
FROM restaurant r
INNER JOIN like_res lr ON r.res_id = lr.res_id
GROUP BY r.res_id, r.res_name
ORDER BY total_like DESC
LIMIT 2;

-- Câu 3: Tìm người đã đặt hàng nhiều nhất
-- Cách A: Tính theo số lần đặt hàng (số đơn hàng)
SELECT 
    u.user_id, 
    u.full_name, 
    u.email, 
    COUNT(o.food_id) AS total_orders
FROM `user` u
INNER JOIN `order` o ON u.user_id = o.user_id
GROUP BY u.user_id, u.full_name, u.email
ORDER BY total_orders DESC
LIMIT 1;

-- Cách B: Tính theo tổng số lượng (amount) sản phẩm/món ăn đã đặt
SELECT 
    u.user_id, 
    u.full_name, 
    u.email, 
    SUM(o.amount) AS total_amount
FROM `user` u
INNER JOIN `order` o ON u.user_id = o.user_id
GROUP BY u.user_id, u.full_name, u.email
ORDER BY total_amount DESC
LIMIT 1;

-- Câu 4: Tìm người dùng không hoạt động trong hệ thống
-- (không đặt hàng, không like, không đánh giá nhà hàng)
SELECT 
    u.user_id, 
    u.full_name, 
    u.email
FROM `user` u
LEFT JOIN `order` o ON u.user_id = o.user_id
LEFT JOIN like_res lr ON u.user_id = lr.user_id
LEFT JOIN rate_res rr ON u.user_id = rr.user_id
WHERE o.user_id IS NULL 
  AND lr.user_id IS NULL 
  AND rr.user_id IS NULL;
