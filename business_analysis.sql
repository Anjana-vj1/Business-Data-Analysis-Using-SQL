CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Details (
    detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
-- Insert customer details
INSERT INTO Customers VALUES
(1, 'Anu', 'Chennai', 'India'),
(2, 'Rahul', 'Kochi', 'India'),
(3, 'Priya', 'Bangalore', 'India'),
(4, 'Arun', 'Coimbatore', 'India'),
(5, 'Meena', 'Hyderabad', 'India');

-- Insert product details
INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 50000),
(102, 'Mobile', 'Electronics', 20000),
(103, 'Chair', 'Furniture', 3000),
(104, 'Table', 'Furniture', 5000),
(105, 'Headphones', 'Electronics', 2000);

-- Insert order details
INSERT INTO Orders VALUES
(201, 1, '2026-01-05'),
(202, 2, '2026-01-08'),
(203, 3, '2026-01-10'),
(204, 4, '2026-01-12'),
(205, 5, '2026-01-15');

-- Insert order items
INSERT INTO Order_Details VALUES
(1, 201, 101, 2),
(2, 202, 102, 1),
(3, 203, 103, 3),
(4, 204, 104, 2),
(5, 205, 105, 4);
-- 1. Display all customers
SELECT * FROM Customers;

-- 2. Display all products
SELECT * FROM Products;

-- 3. Find products costing more than 10000
SELECT * FROM Products
WHERE price > 10000;

-- 4. Display products by price
SELECT * FROM Products
ORDER BY price DESC;

-- 5. Count total customers
SELECT COUNT(*) AS Total_Customers
FROM Customers;

-- 6. Find total product price
SELECT SUM(price) AS Total_Product_Price
FROM Products;

-- 7. Find average product price
SELECT AVG(price) AS Average_Price
FROM Products;

-- 8. Find highest product price
SELECT MAX(price) AS Highest_Price
FROM Products;

-- 9. Group products by category
SELECT category, COUNT(*) AS Total_Products
FROM Products
GROUP BY category;

-- 10. Display customer order details
SELECT Customers.customer_name, Orders.order_id, Orders.order_date
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id;

-- 11. Calculate total sales revenue
SELECT SUM(Order_Details.quantity * Products.price)
AS Total_Revenue
FROM Order_Details
INNER JOIN Products
ON Order_Details.product_id = Products.product_id;