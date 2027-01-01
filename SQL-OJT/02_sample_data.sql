-- ============================================================
-- SQL OJT PRACTICAL ASSESSMENT
-- Step 2: Sample Data
-- MySQL 8.0
-- ============================================================
USE sql_ojt_assessment;

-- Clear child tables first so this script can be re-run safely.
DELETE FROM sales;
DELETE FROM employees;
DELETE FROM products;
DELETE FROM customers;
DELETE FROM departments;

-- 3 departments
INSERT INTO departments (department_id, department_name) VALUES
(1, 'IT'),
(2, 'Human Resources'),
(3, 'Sales');

-- 12 employees: 4 per department; varied salaries and cities.
INSERT INTO employees (emp_id, emp_name, department_id, salary, city) VALUES
(101, 'Aarav Patil', 1, 62000.00, 'Nashik'),
(102, 'Isha Shah', 1, 48000.00, 'Pune'),
(103, 'Rohan Deshmukh', 1, 55000.00, 'Mumbai'),
(104, 'Neha Joshi', 1, 31000.00, 'Nashik'),
(105, 'Kabir Kulkarni', 2, 42000.00, 'Pune'),
(106, 'Ananya More', 2, 36000.00, 'Nashik'),
(107, 'Vedant Pawar', 2, 29000.00, 'Mumbai'),
(108, 'Sara Khan', 2, 26000.00, 'Pune'),
(109, 'Aditya Jadhav', 3, 51000.00, 'Mumbai'),
(110, 'Mira Chavan', 3, 39000.00, 'Nashik'),
(111, 'Om Desai', 3, 33000.00, 'Pune'),
(112, 'Diya Sane', 3, 28000.00, 'Mumbai');

-- 10 products across three categories (4 Electronics, 4 Grocery, 2 Stationery).
INSERT INTO products (product_id, product_name, category, price, stock) VALUES
(201, 'Laptop', 'Electronics', 55000.00, 12),
(202, 'Smartphone', 'Electronics', 22000.00, 25),
(203, 'Monitor', 'Electronics', 12500.00, 18),
(204, 'Keyboard', 'Electronics', 1500.00, 40),
(205, 'Rice Bag', 'Grocery', 1800.00, 50),
(206, 'Cooking Oil', 'Grocery', 950.00, 60),
(207, 'Dry Fruits Pack', 'Grocery', 2400.00, 30),
(208, 'Organic Honey', 'Grocery', 650.00, 35),
(209, 'Notebook', 'Stationery', 120.00, 100),
(210, 'Office Chair', 'Furniture', 6500.00, 15);

-- 10 customers; three cities repeat and each has more than two customers.
INSERT INTO customers (customer_id, customer_name, city) VALUES
(301, 'Amit Joshi', 'Nashik'),
(302, 'Priya Patil', 'Nashik'),
(303, 'Rahul Shah', 'Nashik'),
(304, 'Sneha More', 'Pune'),
(305, 'Kunal Desai', 'Pune'),
(306, 'Pooja Kulkarni', 'Pune'),
(307, 'Vikram Pawar', 'Mumbai'),
(308, 'Riya Jadhav', 'Mumbai'),
(309, 'Sahil Khan', 'Mumbai'),
(310, 'Meera Sane', 'Nagpur');

-- 15 sales. total_amount is quantity multiplied by product price.
INSERT INTO sales (sale_id, product_id, customer_id, quantity, total_amount, sale_date) VALUES
(401, 201, 301, 1, 55000.00, '2026-11-01'),
(402, 202, 301, 1, 22000.00, '2026-11-03'),
(403, 203, 302, 1, 12500.00, '2026-11-05'),
(404, 204, 303, 2, 3000.00, '2026-11-06'),
(405, 205, 304, 3, 5400.00, '2026-11-08'),
(406, 206, 304, 2, 1900.00, '2026-11-09'),
(407, 207, 305, 3, 7200.00, '2026-11-10'),
(408, 208, 306, 4, 2600.00, '2026-11-12'),
(409, 209, 307, 10, 1200.00, '2026-11-13'),
(410, 210, 308, 1, 6500.00, '2026-11-14'),
(411, 201, 309, 1, 55000.00, '2026-11-16'),
(412, 202, 310, 1, 22000.00, '2026-11-18'),
(413, 203, 305, 1, 12500.00, '2026-11-20'),
(414, 205, 306, 2, 3600.00, '2026-11-22'),
(415, 207, 301, 1, 2400.00, '2026-11-25');

-- Basic record-count checks (expected: 3, 12, 10, 10, 15).
SELECT 'departments' AS table_name, COUNT(*) AS record_count FROM departments
UNION ALL SELECT 'employees', COUNT(*) FROM employees
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'customers', COUNT(*) FROM customers
UNION ALL SELECT 'sales', COUNT(*) FROM sales;
