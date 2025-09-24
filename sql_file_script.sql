
-- Create Tables 
CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    country VARCHAR(50)
);

CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Insert Sample Data values 
INSERT INTO Customers (name, email, country) VALUES
('Rahul', 'rahul@example.com', 'India'),
('Priya', 'priya@example.com', 'India'),
('John', 'john@example.com', 'USA'),
('Ananya', 'ananya@example.com', 'UK'),
('Carlos', 'carlos@example.com', 'Brazil');

INSERT INTO Products (product_name, category, price) VALUES
('iPhone 14', 'Electronics', 70000.00),
('Samsung TV', 'Electronics', 55000.00),
('Dell Laptop', 'Electronics', 60000.00),
('Nike Shoes', 'Fashion', 5000.00),
('AirPods Pro', 'Electronics', 20000.00);

INSERT INTO Orders (customer_id, order_date) VALUES
(1, '2025-01-15'),
(2, '2025-02-10'),
(3, '2025-02-18'),
(4, '2025-03-05'),
(5, '2025-03-15'),
(1, '2025-04-10'),
(2, '2025-05-12');

INSERT INTO Payments (order_id, product_id, quantity, amount) VALUES
(1, 1, 1, 70000.00),  
(2, 2, 1, 55000.00),   
(3, 3, 1, 60000.00),   
(4, 4, 2, 10000.00),   
(5, 5, 1, 20000.00), 
(6, 1, 1, 70000.00),   
(7, 2, 2, 110000.00);  

-- Print Tables Data 
SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM Payments;

-- Analytical Queries 
-- Top 5 Customers by Total Spending
SELECT c.customer_id, c.name, SUM(p.amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Payments p ON o.order_id = p.order_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC
LIMIT 5;

--  Best-Selling Products by Quantity
SELECT pr.product_id, pr.product_name, SUM(p.quantity) AS total_quantity
FROM Products pr
JOIN Payments p ON pr.product_id = p.product_id
GROUP BY pr.product_id, pr.product_name
ORDER BY total_quantity DESC
LIMIT 5;

-- Revenue by Month
SELECT DATE_FORMAT(o.order_date, '%Y-%m-01') AS month,
       SUM(p.amount) AS monthly_sales
FROM Orders o
JOIN Payments p ON o.order_id = p.order_id
GROUP BY month
ORDER BY month;

-- Average Order Value 
SELECT AVG(order_total) AS avg_order_value
FROM (
    SELECT o.order_id, SUM(p.amount) AS order_total
    FROM Orders o
    JOIN Payments p ON o.order_id = p.order_id
    GROUP BY o.order_id
) AS order_summary;

-- Revenue by Country
SELECT c.country, SUM(p.amount) AS revenue
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Payments p ON o.order_id = p.order_id
GROUP BY c.country
ORDER BY revenue DESC;