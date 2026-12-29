-- ==========================================
-- E-Commerce Order Management System 
-- ==========================================

CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;




CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);


CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    category_id INT,
    price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT NOT NULL,
    added_date DATE NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);


CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone_number VARCHAR(15),
    address VARCHAR(255),
    registration_date DATE NOT NULL
);


CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    status ENUM('Pending', 'Shipped', 'Delivered', 'Cancelled') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);


CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    subtotal DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);


CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_date DATE NOT NULL,
    payment_method ENUM('Credit Card', 'PayPal', 'UPI') NOT NULL,
    payment_status ENUM('Paid', 'Pending', 'Failed') NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);


CREATE TABLE Shipping (
    shipping_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    shipping_date DATE,
    delivery_date DATE,
    shipping_status ENUM('Dispatched', 'In Transit', 'Delivered') NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);



INSERT INTO Categories (category_name) VALUES
('Electronics'), ('Clothing'), ('Footwear'), ('Accessories');

INSERT INTO Products (name, category_id, price, stock_quantity, added_date) VALUES
('Smartphone', 1, 25000.00, 50, '2026-01-10'),
('Laptop', 1, 55000.00, 20, '2026-02-15'),
('T-Shirt', 2, 799.00, 100, '2026-03-01'),
('Running Shoes', 3, 2999.00, 40, '2026-04-05'),
('Watch', 4, 4500.00, 0, '2026-05-12'),
('Headphones', 1, 1999.00, 60, '2026-06-20');

INSERT INTO Customers (name, email, phone_number, address, registration_date) VALUES
('  Rahul Sharma  ', 'rahul@gmail.com', '9876543210', 'Ahmedabad', '2022-05-10'),
('Priya Patel', 'priya@gmail.com', '9876543211', 'Surat', '2023-08-14'),
('Amit Verma', NULL, '9876543212', 'Vadodara', '2024-01-20'),
('Neha Desai', 'neha@gmail.com', '9876543213', 'Rajkot', '2025-03-18'),
('Rohan Mehta', 'rohan@gmail.com', '9876543214', 'Mumbai', '2026-02-10');

INSERT INTO Orders (customer_id, order_date, total_amount, status) VALUES
(1, '2026-07-10', 55000.00, 'Delivered'),
(1, '2026-08-15', 25000.00, 'Delivered'),
(1, '2026-09-20', 2999.00, 'Pending'),
(1, '2026-10-05', 1999.00, 'Shipped'),
(2, '2026-11-12', 1598.00, 'Delivered'),
(3, '2026-10-01', 4500.00, 'Cancelled'),
(4, '2026-12-10', 25000.00, 'Pending');

INSERT INTO Order_Items (order_id, product_id, quantity, subtotal) VALUES
(1, 2, 1, 55000.00),
(2, 1, 1, 25000.00),
(3, 4, 1, 2999.00),
(4, 6, 1, 1999.00),
(5, 3, 2, 1598.00),
(6, 5, 1, 4500.00),
(7, 1, 1, 25000.00);

INSERT INTO Payments (order_id, payment_date, payment_method, payment_status) VALUES
(1, '2026-07-10', 'Credit Card', 'Paid'),
(2, '2026-08-15', 'UPI', 'Paid'),
(3, '2026-09-20', 'UPI', 'Paid'),
(4, '2026-10-05', 'PayPal', 'Paid'),
(5, '2026-11-12', 'UPI', 'Paid'),
(6, '2026-10-01', 'Credit Card', 'Failed'),
(7, '2026-12-10', 'UPI', 'Pending');

INSERT INTO Shipping (order_id, shipping_date, delivery_date, shipping_status) VALUES
(1, '2026-07-11', '2026-07-15', 'Delivered'),
(2, '2026-08-16', '2026-08-19', 'Delivered'),
(4, '2026-10-06', NULL, 'In Transit'),
(5, '2026-11-13', '2026-11-16', 'Delivered');



INSERT INTO Products (name, category_id, price, stock_quantity, added_date)
VALUES ('Smartwatch', 4, 3500.00, 30, '2026-12-29');

INSERT INTO Customers (name, email, phone_number, address, registration_date)
VALUES ('Karan Joshi', 'karan@gmail.com', '9876543215', 'Pune', '2026-12-29');

INSERT INTO Orders (customer_id, order_date, total_amount, status)
VALUES (2, '2026-12-29', 3500.00, 'Pending');


UPDATE Products
SET stock_quantity = stock_quantity - 1
WHERE product_id = 1;


DELETE FROM Payments
WHERE order_id IN (
    SELECT order_id FROM Orders
    WHERE status = 'Cancelled' AND order_date < DATE_SUB(CURDATE(), INTERVAL 30 DAY)
);

DELETE FROM Order_Items
WHERE order_id IN (
    SELECT order_id FROM Orders
    WHERE status = 'Cancelled' AND order_date < DATE_SUB(CURDATE(), INTERVAL 30 DAY)
);

DELETE FROM Shipping
WHERE order_id IN (
    SELECT order_id FROM Orders
    WHERE status = 'Cancelled' AND order_date < DATE_SUB(CURDATE(), INTERVAL 30 DAY)
);

DELETE FROM Orders
WHERE status = 'Cancelled' AND order_date < DATE_SUB(CURDATE(), INTERVAL 30 DAY);



SELECT * FROM Orders
WHERE order_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH);


SELECT * FROM Products
ORDER BY price DESC
LIMIT 5;


SELECT customer_id, COUNT(order_id) AS total_orders
FROM Orders
GROUP BY customer_id
HAVING COUNT(order_id) > 3;



SELECT o.order_id, o.customer_id, o.status, p.payment_status
FROM Orders o
JOIN Payments p ON o.order_id = p.order_id
WHERE o.status = 'Pending' AND p.payment_status = 'Paid';


SELECT * FROM Products
WHERE NOT stock_quantity = 0;


SELECT DISTINCT c.*
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
WHERE YEAR(c.registration_date) > 2022 OR o.total_amount > 10000;



SELECT * FROM Products
ORDER BY price DESC;


SELECT customer_id, COUNT(order_id) AS total_orders
FROM Orders
GROUP BY customer_id;


SELECT cat.category_name, SUM(oi.subtotal) AS total_revenue
FROM Categories cat
JOIN Products p ON cat.category_id = p.category_id
JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY cat.category_name;




SELECT SUM(total_amount) AS total_revenue
FROM Orders;


SELECT p.name, SUM(oi.quantity) AS total_sold
FROM Products p
JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.name
ORDER BY total_sold DESC
LIMIT 1;


SELECT AVG(total_amount) AS average_order_value
FROM Orders;


SELECT p.name AS product_name, c.category_name
FROM Products p
INNER JOIN Categories c ON p.category_id = c.category_id;


SELECT o.order_id, o.order_date, o.total_amount, c.name AS customer_name, c.email
FROM Orders o
LEFT JOIN Customers c ON o.customer_id = c.customer_id;


SELECT o.order_id, o.order_date, o.status
FROM Shipping s
RIGHT JOIN Orders o ON s.order_id = o.order_id
WHERE s.shipping_id IS NULL;


SELECT c.customer_id, c.name
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL
UNION
SELECT c.customer_id, c.name
FROM Customers c
RIGHT JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;



SELECT * FROM Orders
WHERE customer_id IN (
    SELECT customer_id FROM Customers
    WHERE YEAR(registration_date) > 2022
);


SELECT * FROM Customers
WHERE customer_id = (
    SELECT customer_id
    FROM Orders
    GROUP BY customer_id
    ORDER BY SUM(total_amount) DESC
    LIMIT 1
);


SELECT * FROM Products
WHERE product_id NOT IN (
    SELECT DISTINCT product_id FROM Order_Items
);


SELECT MONTH(order_date) AS order_month, COUNT(order_id) AS total_orders
FROM Orders
GROUP BY MONTH(order_date)
ORDER BY order_month;


SELECT shipping_id, order_id, DATEDIFF(delivery_date, shipping_date) AS delivery_days
FROM Shipping
WHERE delivery_date IS NOT NULL;


SELECT order_id, DATE_FORMAT(order_date, '%d-%m-%Y') AS formatted_date
FROM Orders;


SELECT UPPER(name) AS product_name_upper
FROM Products;


SELECT TRIM(name) AS trimmed_customer_name
FROM Customers;


SELECT name, COALESCE(email, 'Not Provided') AS email_address
FROM Customers;


SELECT customer_id,
       SUM(total_amount) AS total_spent,
       RANK() OVER (ORDER BY SUM(total_amount) DESC) AS spending_rank
FROM Orders
GROUP BY customer_id;


SELECT MONTH(order_date) AS order_month,
       SUM(total_amount) AS monthly_revenue,
       SUM(SUM(total_amount)) OVER (ORDER BY MONTH(order_date)) AS cumulative_revenue
FROM Orders
GROUP BY MONTH(order_date);


SELECT order_id,
       order_date,
       COUNT(order_id) OVER (ORDER BY order_date, order_id) AS running_total_orders
FROM Orders;



SELECT c.customer_id,
       c.name,
       COALESCE(SUM(o.total_amount), 0) AS total_spent,
       CASE
           WHEN SUM(o.total_amount) > 50000 THEN 'Gold'
           WHEN SUM(o.total_amount) BETWEEN 20000 AND 50000 THEN 'Silver'
           ELSE 'Bronze'
       END AS Loyalty_Status
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name;


SELECT p.product_id,
       p.name,
       COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
       CASE
           WHEN SUM(oi.quantity) > 500 THEN 'Best Seller'
           WHEN SUM(oi.quantity) BETWEEN 200 AND 500 THEN 'Popular'
           ELSE 'Regular'
       END AS product_category
FROM Products p
LEFT JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.name;