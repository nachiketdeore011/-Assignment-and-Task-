# SQL OJT Practical Assessment

A MySQL 8.0 practical project based on a 25-question SQL assessment (100 marks). It demonstrates relational database setup, sample data creation, aggregate functions, grouping, filtering grouped results, aliases, joins, CASE expressions, and business reporting.

## Repository contents

```text
SQL-OJT/
├── 01_database_setup.sql
├── 02_sample_data.sql
├── 03_practical_solutions.sql
├── README.md
└── screenshots/
    └── .gitkeep
```

## Requirements

- MySQL Server 8.0 or compatible
- MySQL Workbench (recommended)

## Run the project

Run the scripts in this order in MySQL Workbench:

1. Open and execute `01_database_setup.sql` to create the database and five tables.
2. Execute `02_sample_data.sql` to insert the sample records.
3. Execute `03_practical_solutions.sql` to run the numbered solutions for all 25 assessment questions.

Select the full script and use the lightning-bolt Execute button. Confirm that the active schema is `sql_ojt_assessment`.

## Database schema

| Table | Purpose | Primary key |
|---|---|---|
| departments | Department master data | department_id |
| employees | Employee details and salaries | emp_id |
| products | Product catalogue and stock | product_id |
| customers | Customer details | customer_id |
| sales | Customer product transactions | sale_id |

Foreign keys:
- employees.department_id references departments.department_id
- sales.product_id references products.product_id
- sales.customer_id references customers.customer_id

## Sample data

The sample-data script inserts:
- 3 departments
- 12 employees
- 10 products
- 10 customers
- 15 sales transactions

The records intentionally repeat departments, cities, product categories, and customer IDs across sales so the assessment's GROUP BY and HAVING queries return useful results. Sales amounts are consistent with product price multiplied by quantity.

## Assessment coverage

| Section | Questions | Concepts |
|---|---:|---|
| A | 1–5 | SUM, AVG, COUNT, MAX, MIN |
| B | 6–10 | GROUP BY and aggregate reports |
| C | 11–15 | HAVING |
| D | 16–20 | WHERE, HAVING, aliases |
| E | 21–25 | Joins, business reports, CASE |

## Notes

- Currency amounts are represented in INR (₹) as described in the assessment.
- The scripts use explicit primary and foreign key constraints.
- The sample-data script deletes existing rows from these five project tables before inserting its sample records. Do not run it against a database containing data you need to preserve.
- Query outputs should be verified in MySQL Workbench. Screenshots can be added to the `screenshots/` folder after execution; no execution screenshots are included until captured from a real MySQL run.

## Learning outcomes

- Create relational tables and enforce referential integrity.
- Insert and query related records.
- Distinguish row filtering with WHERE from group filtering with HAVING.
- Use aggregate functions and GROUP BY.
- Join tables to produce customer and department reports.
- Use CASE to classify employees by salary.

---
Prepared as an SQL OJT practical learning project.
