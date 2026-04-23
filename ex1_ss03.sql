CREATE DATABASE ex1_ss03;
USE ex1_ss03;

CREATE TABLE products (
	product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    origina_price DECIMAL(18 , 2)
);

INSERT INTO products (product_id, product_name, category, origina_price)
VALUES 
(1, 'i Phone 15',  'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 1500000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000);

-- việc bay màu lợi nhuận của siêu thị tại vị chưa thêm where để xác định danh mục cần giảm giá, từ đó dẫn đến sự cố giảm giả toàn bộ sản phẩm trong siêu thị
-- em đã thêm where giúp xác đinh đúng danh mục cần giảm giá là điện tử
SET SQL_SAFE_UPDATES = 0;
UPDATE products
SET origina_price = origina_price * 0.9
WHERE category = 'Electronics';
