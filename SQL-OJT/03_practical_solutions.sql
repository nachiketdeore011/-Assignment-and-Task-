-- ============================================================
-- SQL OJT PRACTICAL ASSESSMENT
-- Step 3: Solutions to all 25 questions
-- MySQL 8.0 | Each query is numbered to match the PDF.
-- ============================================================
USE sql_ojt_assessment;

-- A. AGGREGATE FUNCTIONS

-- Q1. Find the total salary of all employees.
SELECT SUM(salary) AS Total_Salary
FROM employees;

-- Q2. Find the average salary of employees.
SELECT AVG(salary) AS Average_Salary
FROM employees;

-- Q3. Count the total number of employees.
SELECT COUNT(*) AS Total_Employees
FROM employees;

-- Q4. Find the highest and lowest product prices.
SELECT MAX(price) AS Highest_Price,
       MIN(price) AS Lowest_Price
FROM products;

-- Q5. Calculate the total sales amount.
SELECT SUM(total_amount) AS Total_Sales_Amount
FROM sales;


-- B. GROUP BY

-- Q6. Display the total salary of employees in each department.
SELECT department_id, SUM(salary) AS Total_Salary
FROM employees
GROUP BY department_id
ORDER BY department_id;

-- Q7. Find the average salary of each department.
SELECT department_id, AVG(salary) AS Average_Salary
FROM employees
GROUP BY department_id
ORDER BY department_id;

-- Q8. Count the number of employees in each city.
SELECT city, COUNT(*) AS Employee_Count
FROM employees
GROUP BY city
ORDER BY city;

-- Q9. Count the number of products in each category.
SELECT category, COUNT(*) AS Product_Count
FROM products
GROUP BY category
ORDER BY category;

-- Q10. Find the total sales amount for each customer.
SELECT c.customer_id, c.customer_name,
       SUM(s.total_amount) AS Total_Purchase_Amount
FROM customers AS c
INNER JOIN sales AS s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY c.customer_id;


-- C. HAVING

-- Q11. Display departments having more than 2 employees.
SELECT department_id, COUNT(*) AS Employee_Count
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 2;

-- Q12. Display departments having an average salary greater than Rs. 25,000.
SELECT department_id, AVG(salary) AS Average_Salary
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 25000;

-- Q13. Display product categories having more than 3 products.
SELECT category, COUNT(*) AS Product_Count
FROM products
GROUP BY category
HAVING COUNT(*) > 3;

-- Q14. Display cities having more than 2 customers.
SELECT city, COUNT(*) AS Customer_Count
FROM customers
GROUP BY city
HAVING COUNT(*) > 2;

-- Q15. Display customers whose total purchase amount exceeds Rs. 5,000.
SELECT c.customer_id, c.customer_name,
       SUM(s.total_amount) AS Total_Purchase_Amount
FROM customers AS c
INNER JOIN sales AS s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(s.total_amount) > 5000;


-- D. WHERE, HAVING AND ALIASES

-- Q16. Count employees whose salary is greater than Rs. 20,000.
SELECT COUNT(*) AS Total_Employees
FROM employees
WHERE salary > 20000;

-- Q17. Find the average price of Electronics products.
SELECT AVG(price) AS Average_Price
FROM products
WHERE category = 'Electronics';

-- Q18. Department-wise counts for employees earning above Rs. 20,000;
-- show only departments having at least 2 such employees.
SELECT department_id, COUNT(*) AS Employee_Count
FROM employees
WHERE salary > 20000
GROUP BY department_id
HAVING COUNT(*) >= 2;

-- Q19. Category-wise average prices for products priced above Rs. 500;
-- show categories whose resulting average is above Rs. 1,000.
SELECT category, AVG(price) AS Average_Price
FROM products
WHERE price > 500
GROUP BY category
HAVING AVG(price) > 1000;

-- Q20. Customer-wise sales for transactions above Rs. 500;
-- show customers whose qualifying sales total exceeds Rs. 2,000.
SELECT c.customer_id, c.customer_name,
       SUM(s.total_amount) AS Total_Sales
FROM customers AS c
INNER JOIN sales AS s ON c.customer_id = s.customer_id
WHERE s.total_amount > 500
GROUP BY c.customer_id, c.customer_name
HAVING SUM(s.total_amount) > 2000;


-- E. PRACTICAL BUSINESS REPORTS

-- Q21. Department-wise employee count, total salary and average salary.
SELECT d.department_id, d.department_name,
       COUNT(e.emp_id) AS Total_Employees,
       SUM(e.salary) AS Total_Salary,
       AVG(e.salary) AS Average_Salary
FROM departments AS d
LEFT JOIN employees AS e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY d.department_id;

-- Q22. Category-wise minimum, maximum and average product price.
SELECT category,
       MIN(price) AS Minimum_Price,
       MAX(price) AS Maximum_Price,
       AVG(price) AS Average_Price
FROM products
GROUP BY category
ORDER BY category;

-- Q23. Customer-wise total quantity purchased and total purchase amount.
SELECT c.customer_id, c.customer_name,
       SUM(s.quantity) AS Total_Quantity,
       SUM(s.total_amount) AS Total_Purchase_Amount
FROM customers AS c
INNER JOIN sales AS s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY c.customer_id;

-- Q24. Group employees into High Salary (>= Rs. 30,000)
-- and Low Salary (< Rs. 30,000), then count each group.
SELECT
    CASE
        WHEN salary >= 30000 THEN 'High Salary'
        ELSE 'Low Salary'
    END AS Salary_Group,
    COUNT(*) AS Employee_Count
FROM employees
GROUP BY
    CASE
        WHEN salary >= 30000 THEN 'High Salary'
        ELSE 'Low Salary'
    END;

-- Q25. Product-wise total quantity sold and revenue;
-- display only products with revenue above Rs. 5,000.
SELECT p.product_id, p.product_name,
       SUM(s.quantity) AS Total_Quantity_Sold,
       SUM(s.total_amount) AS Total_Revenue
FROM products AS p
INNER JOIN sales AS s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(s.total_amount) > 5000
ORDER BY Total_Revenue DESC;
