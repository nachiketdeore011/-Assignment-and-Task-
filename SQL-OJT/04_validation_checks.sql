-- ============================================================
-- SQL OJT PRACTICAL ASSESSMENT
-- Step 4: Dataset and Relationship Validation
-- Run after 01_database_setup.sql and 02_sample_data.sql.
-- These checks validate assessment setup; they are not part
-- of the 25 marked questions.
-- ============================================================
USE sql_ojt_assessment;

-- 1. Required row counts.
SELECT 'departments' AS table_name, COUNT(*) AS actual_count,
       3 AS minimum_required,
       IF(COUNT(*) >= 3, 'PASS', 'FAIL') AS status
FROM departments
UNION ALL
SELECT 'employees', COUNT(*), 10,
       IF(COUNT(*) >= 10, 'PASS', 'FAIL') FROM employees
UNION ALL
SELECT 'products', COUNT(*), 10,
       IF(COUNT(*) >= 10, 'PASS', 'FAIL') FROM products
UNION ALL
SELECT 'customers', COUNT(*), 10,
       IF(COUNT(*) >= 10, 'PASS', 'FAIL') FROM customers
UNION ALL
SELECT 'sales', COUNT(*), 15,
       IF(COUNT(*) >= 15, 'PASS', 'FAIL') FROM sales;

-- 2. Confirm repeated departments, employee cities, product
-- categories, and customer IDs across sales.
SELECT department_id, COUNT(*) AS employees_per_department
FROM employees GROUP BY department_id ORDER BY department_id;

SELECT city, COUNT(*) AS employees_per_city
FROM employees GROUP BY city ORDER BY city;

SELECT category, COUNT(*) AS products_per_category
FROM products GROUP BY category ORDER BY category;

SELECT customer_id, COUNT(*) AS sales_per_customer
FROM sales GROUP BY customer_id ORDER BY customer_id;

-- 3. Foreign-key orphan checks. Each query should return zero rows.
SELECT e.emp_id, e.department_id
FROM employees AS e
LEFT JOIN departments AS d ON d.department_id = e.department_id
WHERE d.department_id IS NULL;

SELECT s.sale_id, s.product_id
FROM sales AS s
LEFT JOIN products AS p ON p.product_id = s.product_id
WHERE p.product_id IS NULL;

SELECT s.sale_id, s.customer_id
FROM sales AS s
LEFT JOIN customers AS c ON c.customer_id = s.customer_id
WHERE c.customer_id IS NULL;

-- 4. Sales arithmetic check. This query should return zero rows.
SELECT s.sale_id, s.total_amount,
       p.price * s.quantity AS calculated_amount
FROM sales AS s
JOIN products AS p ON p.product_id = s.product_id
WHERE s.total_amount <> p.price * s.quantity;

-- 5. Threshold coverage checks for the assessment.
SELECT category, COUNT(*) AS product_count
FROM products
GROUP BY category
HAVING COUNT(*) > 3;

SELECT city, COUNT(*) AS customer_count
FROM customers
GROUP BY city
HAVING COUNT(*) > 2;

SELECT department_id, COUNT(*) AS employees_above_20000
FROM employees
WHERE salary > 20000
GROUP BY department_id
HAVING COUNT(*) >= 2;

SELECT category, AVG(price) AS average_price
FROM products
WHERE price > 500
GROUP BY category
HAVING AVG(price) > 1000;

SELECT COUNT(*) AS transactions_above_500
FROM sales
WHERE total_amount > 500;

SELECT COUNT(*) AS transactions_at_or_below_500
FROM sales
WHERE total_amount <= 500;
