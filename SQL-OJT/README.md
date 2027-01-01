# SQL OJT Practical Assessment

A MySQL 8.0 learning project based on a 25-question practical assessment worth 100 marks. The assessment covers aggregate functions, GROUP BY, HAVING, WHERE, aliases and practical business reports.

## Repository structure

```text
SQL-OJT/
├── 01_database_setup.sql
├── 02_sample_data.sql
├── 03_practical_solutions.sql
├── 04_validation_checks.sql
├── README.md
└── screenshots/
    └── .gitkeep
```

## Requirements

- MySQL Server 8.0 or compatible
- MySQL Workbench (recommended)

## Run order

Run each script in MySQL Workbench, in this order:

1. `01_database_setup.sql` — creates database `sql_ojt_assessment` and five related tables.
2. `02_sample_data.sql` — inserts the assessment dataset.
3. `04_validation_checks.sql` — checks row counts, repeated groups, foreign-key consistency, sales arithmetic and threshold coverage.
4. `03_practical_solutions.sql` — executes the 25 numbered assessment solutions.

Select the full script and click the lightning-bolt Execute button. Confirm that the active schema is `sql_ojt_assessment`.

> **Data warning:** The sample-data script deletes existing rows from these five project tables before inserting its sample dataset. Do not run it against a database containing data you need to preserve.

## Database schema

| Table | Columns | Primary key |
|---|---|---|
| departments | department_id, department_name | department_id |
| employees | emp_id, emp_name, department_id, salary, city | emp_id |
| products | product_id, product_name, category, price, stock | product_id |
| customers | customer_id, customer_name, city | customer_id |
| sales | sale_id, product_id, customer_id, quantity, total_amount, sale_date | sale_id |

Foreign keys:
- `employees.department_id` references `departments.department_id`
- `sales.product_id` references `products.product_id`
- `sales.customer_id` references `customers.customer_id`

## Sample data

The provided dataset contains 3 departments, 12 employees, 10 products, 10 customers and 15 sales. It repeats departments, cities, categories and customer IDs. It includes Electronics products, varied salaries and prices, and sales amounts that meet and fail the assessment thresholds.

Every sample sale amount is calculated as product price multiplied by quantity. The dataset includes transactions above and at/below Rs. 500 for the Q20 filter, product categories with more than three products for Q13, and customer cities with more than two customers for Q14.

## Assessment coverage

| Section | Questions | Topics |
|---|---:|---|
| A | 1–5 | SUM, AVG, COUNT, MAX, MIN |
| B | 6–10 | GROUP BY and aggregate reports |
| C | 11–15 | HAVING |
| D | 16–20 | WHERE, HAVING and aliases |
| E | 21–25 | Joins, business reports and CASE |

All 25 questions are numbered in `03_practical_solutions.sql` to match the supplied assessment.

## Validation and evidence

`04_validation_checks.sql` contains supplementary checks. These verify minimum record counts, groups, foreign-key relationships, sales arithmetic and assessment threshold coverage.

The `screenshots/` folder contains a `README.md` checklist with the exact evidence to capture and suggested filenames. Add genuine MySQL Workbench screenshots to this folder after running the scripts locally. GitHub Actions success is automated MySQL 8.0 execution evidence; it is not a local Workbench screenshot or proof of local execution.

## Learning outcomes

- Create relational tables with primary and foreign keys.
- Insert and validate related sample records.
- Use aggregate functions and GROUP BY.
- Distinguish WHERE row filtering from HAVING group filtering.
- Join related tables to prepare customer and department reports.
- Use CASE expressions to classify data.
