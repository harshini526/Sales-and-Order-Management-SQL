
CREATE DATABASE sales_management;
USE sales_management;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    stock INT
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),
    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);

INSERT INTO Customers VALUES
(1, 'Arun', 'Hyderabad'),
(2, 'Priya', 'Bangalore'),
(3, 'Rahul', 'Chennai');

INSERT INTO Products VALUES
(101, 'Laptop', 50000, 10),
(102, 'Mouse', 500, 50),
(103, 'Keyboard', 1200, 30);

INSERT INTO Orders VALUES
(201, 1, '2026-01-10'),
(202, 2, '2026-01-12'),
(203, 1, '2026-01-15');

INSERT INTO Order_Items VALUES
(1, 201, 101, 1),
(2, 201, 102, 2),
(3, 202, 103, 1),
(4, 203, 102, 3);

-- Display customer orders
SELECT c.customer_name, o.order_id, o.order_date
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id;

-- Calculate total order amount
SELECT o.order_id,
SUM(oi.quantity * p.price) AS total_amount
FROM Orders o
JOIN Order_Items oi
ON o.order_id = oi.order_id
JOIN Products p
ON oi.product_id = p.product_id
GROUP BY o.order_id;

-- Find total sales by product
SELECT p.product_name,
SUM(oi.quantity) AS total_quantity_sold,
SUM(oi.quantity * p.price) AS total_sales
FROM Products p
JOIN Order_Items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name;

-- Find products below stock level
SELECT product_name, stock
FROM Products
WHERE stock < 20;

