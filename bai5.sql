create database bai5;

use bai5;

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    total_orders INT CHECK (total_orders >= 0),
    created_at DATETIME ,
    updated_at DATETIME 
);

SELECT 
    user_name AS Ten_Khach_Hang,
    CASE
        WHEN total_orders  THEN 'Mới' 
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders >= 100 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang
FROM users;

-- Dùng CASE WHEN trong SELECT
-- Cho phép rẽ nhánh logic  và tạo cột ảo Xep_Hang ngay khi query.

