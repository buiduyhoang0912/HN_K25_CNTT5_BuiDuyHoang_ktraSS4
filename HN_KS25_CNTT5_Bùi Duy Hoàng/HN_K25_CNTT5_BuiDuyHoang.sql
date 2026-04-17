CREATE DATABASE ShopManager;
USE ShopManager;

CREATE TABLE Categories (
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(255) NOT NULL
);

CREATE TABLE Products (
	product_id INT PRIMARY KEY AUTO_INCREMENT,
	product_name VARCHAR(255) NOT NULL,
	price DECIMAL(10,2) NOT NULL CHECK(price > 0),
	stock INT NOT NULL CHECK(stock >= 0),
	category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

INSERT INTO Categories (category_name)
VALUES 
(N'Điện tử'),
(N'Thời trang');

-- Chèn dữ liệu vào Products
INSERT INTO Products (product_name, price, stock, category_id)
VALUES
(N'iPhone 15', 25000000, 10, 1),
(N'Samsung S23', 20000000, 5, 1),
(N'Áo sơ mi nam', 500000, 50, 2),
(N'Giày thể thao', 1200000, 20, 2);

UPDATE Products
SET price = 26000000
WHERE product_id = 1;

UPDATE Products
SET stock = stock + 10
WHERE category_id = 1;

DELETE FROM Products WHERE product_id = 4;

DELETE FROM Products WHERE price < 1000000;

SELECT * FROM Products;

SELECT * FROM Products 
WHERE stock > 15;

SELECT * FROM Products
WHERE 1000000 < price AND price < 25000000;

SELECT * FROM Products 
WHERE NOT(product_name = 'iPhone 15') AND stock > 0;

SELECT * FROM Products
WHERE NOT(category_id = 1) AND price > 500000
