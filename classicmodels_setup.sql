-- Create the Database
CREATE DATABASE classicmodels;
USE classicmodels;

-- Create Tables
CREATE TABLE payments (
    customerNumber INT,
    checkNumber VARCHAR(50) PRIMARY KEY,
    paymentDate DATE,
    amount DECIMAL(10,2)
);

CREATE TABLE orders (
    orderNumber INT PRIMARY KEY,
    orderDate DATE,
    requiredDate DATE,
    shippedDate DATE,
    status VARCHAR(50)
);

CREATE TABLE employees (
    employeeNumber INT PRIMARY KEY,
    lastName VARCHAR(50),
    firstName VARCHAR(50),
    email VARCHAR(100),
    jobTitle VARCHAR(50)
);

CREATE TABLE offices (
    officeCode INT PRIMARY KEY,
    city VARCHAR(50),
    phone VARCHAR(50),
    addressLine1 VARCHAR(100),
    country VARCHAR(50)
);

CREATE TABLE products (
    productCode VARCHAR(15) PRIMARY KEY,
    productName VARCHAR(100),
    productLine VARCHAR(50),
    quantityInStock INT,
    buyPrice DECIMAL(10,2)
);

-- Insert Sample Data
INSERT INTO payments VALUES (101, 'CHK001', '2025-01-05', 500.00);
INSERT INTO payments VALUES (102, 'CHK002', '2025-02-10', 750.00);

INSERT INTO orders VALUES (2001, '2025-03-01', '2025-03-10', NULL, 'In Process');
INSERT INTO orders VALUES (2002, '2025-02-15', '2025-02-25', '2025-02-20', 'Shipped');

INSERT INTO employees VALUES (1, 'Smith', 'John', 'john.smith@classic.com', 'Sales Rep');
INSERT INTO employees VALUES (2, 'Brown', 'Lisa', 'lisa.brown@classic.com', 'Manager');

INSERT INTO offices VALUES (1, 'Nairobi', '+254-700-123456', 'Kenyatta Ave', 'Kenya');
INSERT INTO offices VALUES (2, 'London', '+44-20-123456', 'Baker Street', 'UK');

INSERT INTO products VALUES ('P001', 'Ferrari Car Model', 'Classic Cars', 25, 500.00);
INSERT INTO products VALUES ('P002', 'Lamborghini Model', 'Classic Cars', 15, 800.00);
INSERT INTO products VALUES ('P003', 'Porsche Model', 'Classic Cars', 30, 600.00);
INSERT INTO products VALUES ('P004', 'Mini Cooper Model', 'Classic Cars', 40, 200.00);
INSERT INTO products VALUES ('P005', 'VW Beetle Model', 'Classic Cars', 50, 300.00);
INSERT INTO products VALUES ('P006', 'Ford Mustang Model', 'Classic Cars', 20, 400.00);

-- Queries

-- 1. Payments query
SELECT checkNumber, paymentDate, amount FROM payments;

-- 2. Orders in process
SELECT orderDate, requiredDate, status
FROM orders
WHERE status = 'In Process'
ORDER BY orderDate DESC;

-- 3. Sales reps
SELECT firstName, lastName, email
FROM employees
WHERE jobTitle = 'Sales Rep'
ORDER BY employeeNumber DESC;

-- 4. All offices
SELECT * FROM offices;

-- 5. Top 5 cheapest products
SELECT productName, quantityInStock
FROM products
ORDER BY buyPrice ASC
LIMIT 5;
