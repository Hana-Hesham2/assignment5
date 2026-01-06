--------------------------------------------------- PART 3 -----------------------------------------------
--1- Create the required tables for the retail store database based on the tables structure and relationships.
CREATE DATABASE RETAIL_STORE;

CREATE TABLE Suppliers (
    SupplierID INT IDENTITY(1,1) PRIMARY KEY,
	SupplierName VARCHAR(100),
    ContactNumber VARCHAR(15)
);

CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2),
    StockQuantity INT,
    SupplierID INT,
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

CREATE TABLE Sales (
    SaleID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT,
    QuantitySold INT,
    SaleDate DATE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

---------------------------------------------------
-- 2- Add Category column
ALTER TABLE Products ADD Category VARCHAR(50);

-- 3- Remove Category column
ALTER TABLE Products DROP COLUMN Category;

-- 4- Modify ContactNumber
ALTER TABLE Suppliers ALTER COLUMN ContactNumber VARCHAR(15);

-- 5- Add NOT NULL to ProductName
ALTER TABLE Products 
ALTER COLUMN ProductName VARCHAR(100) NOT NULL;

---------------------------------------------------
-- 6- Inserts

-- a. Add Supplier
INSERT INTO Suppliers (SupplierName, ContactNumber)
VALUES ('FreshFoods', '01001234567');

-- b. Add Products
INSERT INTO Products (ProductName, Price, StockQuantity, SupplierID)
VALUES 
('Milk', 15.00, 50, 1),
('Bread', 10.00, 30, 1),
('Eggs', 20.00, 40, 1);

-- c. Add Sale
INSERT INTO Sales (ProductID, QuantitySold, SaleDate)
VALUES (1, 2, '2025-05-20');

---------------------------------------------------
-- 7- Update Bread price
UPDATE Products 
SET Price = 25.00 
WHERE ProductName = 'Bread';

-- 8- Delete Eggs
DELETE FROM Products 
WHERE ProductName = 'Eggs';

---------------------------------------------------
-- 9- Total quantity sold for each product
SELECT p.ProductName, SUM(s.QuantitySold) AS TotalSold
FROM Products p
LEFT JOIN Sales s ON p.ProductID = s.ProductID
GROUP BY p.ProductName;

-- 10- Product with highest stock
SELECT TOP 1 *
FROM Products
ORDER BY StockQuantity DESC;

-- 11- Suppliers starting with 'F'
SELECT * FROM Suppliers
WHERE SupplierName LIKE 'F%';

-- 12- Products never sold
SELECT * FROM Products
WHERE ProductID NOT IN (SELECT ProductID FROM Sales);

-- 13- Sales with product name and date
SELECT p.ProductName, s.SaleDate, s.QuantitySold
FROM Sales s
JOIN Products p ON s.ProductID = p.ProductID;

---------------------------------------------------
-- 14- Create user and grant permissions
CREATE LOGIN store_manager WITH PASSWORD = 'password';
CREATE USER store_manager FOR LOGIN store_manager;

GRANT SELECT, INSERT, UPDATE ON Suppliers TO store_manager;
GRANT SELECT, INSERT, UPDATE ON Products TO store_manager;
GRANT SELECT, INSERT, UPDATE ON Sales TO store_manager;

-- 15- Revoke UPDATE permission
REVOKE UPDATE ON Suppliers FROM store_manager;
REVOKE UPDATE ON Products FROM store_manager;
REVOKE UPDATE ON Sales FROM store_manager;

-- 16- Grant DELETE only on Sales table
GRANT DELETE ON Sales TO store_manager;