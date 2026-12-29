-- Week 3: Business Data Analysis Using SQL
-- Dataset: fictional sample customers and sales for a small retail business.
-- Compatible with MySQL 8+ and SQLite (no vendor-specific syntax required).

-- Re-run safely
DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS customers;

-- 1. Create two related tables
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(60) NOT NULL,
    signup_date DATE NOT NULL
);

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    sale_date DATE NOT NULL,
    product VARCHAR(100) NOT NULL,
    category VARCHAR(60) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 2. Insert sample customer records
INSERT INTO customers (customer_id, customer_name, city, signup_date) VALUES
(1, 'Aarav Mehta', 'Mumbai', '2025-01-12'),
(2, 'Diya Shah', 'Pune', '2025-02-03'),
(3, 'Ishaan Rao', 'Bengaluru', '2025-02-18'),
(4, 'Meera Iyer', 'Mumbai', '2025-03-01'),
(5, 'Kabir Khan', 'Delhi', '2025-03-15'),
(6, 'Ananya Das', 'Pune', '2025-04-07'),
(7, 'Rohan Patel', 'Ahmedabad', '2025-04-21'),
(8, 'Sara Thomas', 'Bengaluru', '2025-05-09');

-- 3. Insert sample sales records
INSERT INTO sales (sale_id, customer_id, sale_date, product, category, quantity, unit_price) VALUES
(101, 1, '2025-05-02', 'Wireless Mouse', 'Accessories', 2, 650.00),
(102, 2, '2025-05-03', 'Keyboard', 'Accessories', 1, 1200.00),
(103, 1, '2025-05-11', 'Laptop Stand', 'Accessories', 1, 950.00),
(104, 3, '2025-05-12', 'Monitor', 'Electronics', 1, 12500.00),
(105, 4, '2025-05-14', 'USB-C Hub', 'Accessories', 2, 1800.00),
(106, 5, '2025-05-18', 'Headphones', 'Electronics', 1, 3200.00),
(107, 2, '2025-05-21', 'Webcam', 'Electronics', 1, 2400.00),
(108, 6, '2025-05-23', 'Keyboard', 'Accessories', 2, 1200.00),
(109, 3, '2025-05-26', 'Wireless Mouse', 'Accessories', 1, 650.00),
(110, 7, '2025-05-28', 'Monitor', 'Electronics', 1, 12500.00),
(111, 8, '2025-06-01', 'Headphones', 'Electronics', 2, 3200.00),
(112, 4, '2025-06-04', 'Webcam', 'Electronics', 1, 2400.00),
(113, 1, '2025-06-07', 'Keyboard', 'Accessories', 1, 1200.00),
(114, 6, '2025-06-09', 'Laptop Stand', 'Accessories', 2, 950.00),
(115, 5, '2025-06-12', 'USB-C Hub', 'Accessories', 1, 1800.00),
(116, 8, '2025-06-15', 'Monitor', 'Electronics', 1, 12500.00);

-- 4. SELECT: inspect all sales with calculated revenue
SELECT
    sale_id,
    product,
    category,
    quantity,
    unit_price,
    quantity * unit_price AS revenue
FROM sales;

-- 5. WHERE: find electronics sales above Rs. 3,000 revenue
SELECT
    sale_id, product, category, quantity,
    quantity * unit_price AS revenue
FROM sales
WHERE category = 'Electronics'
  AND quantity * unit_price > 3000;

-- 6. ORDER BY: rank individual sales by revenue, highest first
SELECT
    sale_id, product, quantity,
    quantity * unit_price AS revenue
FROM sales
ORDER BY revenue DESC;

-- 7. GROUP BY: revenue and number of transactions by category
SELECT
    category,
    COUNT(*) AS transactions,
    SUM(quantity * unit_price) AS total_revenue
FROM sales
GROUP BY category
ORDER BY total_revenue DESC;

-- 8. GROUP BY: revenue by city (requires a JOIN)
SELECT
    c.city,
    SUM(s.quantity * s.unit_price) AS total_revenue
FROM customers AS c
JOIN sales AS s
    ON c.customer_id = s.customer_id
GROUP BY c.city
ORDER BY total_revenue DESC;

-- 9. JOIN: combine customer details with each purchase
SELECT
    s.sale_id,
    c.customer_name,
    c.city,
    s.sale_date,
    s.product,
    s.quantity,
    s.quantity * s.unit_price AS revenue
FROM sales AS s
INNER JOIN customers AS c
    ON s.customer_id = c.customer_id
ORDER BY s.sale_date, s.sale_id;

-- 10. Bonus: identify the top customers by lifetime revenue
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(s.sale_id) AS number_of_orders,
    SUM(s.quantity * s.unit_price) AS lifetime_revenue
FROM customers AS c
JOIN sales AS s
    ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY lifetime_revenue DESC;
