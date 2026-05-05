CREATE DATABASE customer_db;
use customer_db;

CREATE TABLE Users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_name VARCHAR(255) NOT NULL,
    total_orders INT
);

INSERT INTO Users (user_name, total_orders) VALUES 
('Hoàng Quân', 600),
('Minh Anh', 250),
('Thu Thủy', 10),
('Gia Bảo', NULL);

SELECT 
    user_name AS Tên_Khách_Hàng,
    CASE 
        WHEN total_orders IS NULL THEN 'Bạc'
		WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders >= 100 AND total_orders <= 500 THEN 'Vàng'
		ELSE 'Bạc'
    END AS Xep_Hang
FROM Users;
