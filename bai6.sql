CREATE DATABASE SHOP;
USE SHOP;

CREATE TABLE PRODUCTS (
    ProductID CHAR(3) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Size VARCHAR(5),
    Price DECIMAL(10,0) CHECK (Price >= 0)
);

INSERT INTO PRODUCTS (ProductID, ProductName, Size, Price) VALUES
('P01', 'Áo sơ mi trắng', 'L', 250000),
('P02', 'Quần Jean xanh', 'M', 450000),
('P03', 'Áo thun Basic', 'XL', 150000),
('P04', 'Áo hoodie', NULL, 200000);

-- Cập nhật giá P02
UPDATE PRODUCTS
SET Price = 400000
WHERE ProductID = 'P02';

UPDATE PRODUCTS
SET Price = Price * 1.1
WHERE ProductID >= 'P01';

DELETE FROM PRODUCTS
WHERE ProductID = 'P03';


SELECT ProductID, ProductName, Size, Price
FROM PRODUCTS;

SELECT ProductName, Size
FROM PRODUCTS;

SELECT ProductID, ProductName, Size, Price
FROM PRODUCTS
WHERE Price > 300000;