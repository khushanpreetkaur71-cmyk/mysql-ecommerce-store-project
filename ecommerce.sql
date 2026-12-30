CREATE DATABASE simple_store;
USE simple_store;

-- 1. Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL
);

-- 2. Products Table
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(50) NOT NULL,
    category VARCHAR(30) NOT NULL,
    price INT NOT NULL
);

-- 3. Orders Table (Connects Customers and Products)
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    quantity INT NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
USE simple_store;

-- Add Customers
INSERT INTO customers (name, city) VALUES
('Aarav', 'Chandigarh'),
('Priya', 'Delhi'),
('Rohan', 'Mumbai'),
('Ananya', 'Bengaluru'),
('Vikram', 'Chandigarh');

-- Add Products
INSERT INTO products (product_name, category, price) VALUES
('Wireless Mouse', 'Electronics', 800),
('Mechanical Keyboard', 'Electronics', 3500),
('Laptop Stand', 'Accessories', 1200),
('USB Cable', 'Accessories', 300);

-- Add Orders
INSERT INTO orders (customer_id, product_id, quantity, order_date) VALUES
(1, 2, 1, '2026-03-01'),
(2, 1, 2, '2026-03-03'),
(3, 3, 1, '2026-03-05'),
(1, 4, 3, '2026-03-10'),
(4, 2, 1, '2026-03-12'),
(5, 1, 1, '2026-03-15');

SELECT product_name, price 
FROM products 
WHERE price > 1000;

SELECT product_name, category, price
FROM products
ORDER BY price DESC;

SELECT * FROM customers where city='chandigarh'ORDER BY name;
SELECT 
    c.name AS customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name;

SELECT 
    p.product_name,
    SUM(o.quantity) AS total_units_sold
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_units_sold DESC;

SELECT 
    category,
    AVG(price) AS average_price
FROM products
GROUP BY category;

SELECT 
    order_id,
    customer_id,
    order_date
FROM orders
WHERE order_date BETWEEN '2026-03-01' AND '2026-03-07';

SELECT 
    c.city,
    SUM(o.quantity * p.price) AS city_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.city
ORDER BY city_revenue DESC;




