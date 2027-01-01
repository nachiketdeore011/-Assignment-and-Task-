-- ============================================================
-- SQL OJT PRACTICAL ASSESSMENT
-- Step 1: Database and Table Creation
-- Platform: MySQL 8.0
-- ============================================================
-- Run this script in MySQL Workbench.
-- It creates the database and the five tables required by
-- the assessment. It does not insert sample records.
-- ============================================================

CREATE DATABASE IF NOT EXISTS sql_ojt_assessment;

USE sql_ojt_assessment;

-- 1. Departments
CREATE TABLE IF NOT EXISTS departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
) ENGINE = InnoDB;

-- 2. Employees
CREATE TABLE IF NOT EXISTS employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department_id INT,
    salary DECIMAL(10,2),
    city VARCHAR(50),
    CONSTRAINT fk_employees_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
) ENGINE = InnoDB;

-- 3. Products
CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
) ENGINE = InnoDB;

-- 4. Customers
CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
) ENGINE = InnoDB;

-- 5. Sales
CREATE TABLE IF NOT EXISTS sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    customer_id INT,
    quantity INT,
    total_amount DECIMAL(10,2),
    sale_date DATE,
    CONSTRAINT fk_sales_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id),
    CONSTRAINT fk_sales_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
) ENGINE = InnoDB;

-- Verify that all five tables exist.
SHOW TABLES;

-- Verify each table structure.
DESCRIBE departments;
DESCRIBE employees;
DESCRIBE products;
DESCRIBE customers;
DESCRIBE sales;
