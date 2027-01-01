# MySQL Workbench Screenshot Checklist

Capture these screenshots in MySQL Workbench after running the project locally. Use genuine screenshots from your own Workbench session; do not use generated or edited images as execution evidence.

## Before capturing
1. Open MySQL Workbench and connect to your local MySQL 8.0 server.
2. Open and execute `01_database_setup.sql`.
3. Open and execute `02_sample_data.sql`.
4. Run `04_validation_checks.sql` and confirm the orphan and arithmetic checks return zero rows.
5. Run `03_practical_solutions.sql`.

## Required screenshots

Save the screenshots in this folder using these filenames:

| Filename | What to show |
|---|---|
| `01_database_and_tables.png` | Schemas panel showing `sql_ojt_assessment` and its five tables |
| `02_sample_data_employees.png` | Employee table data grid |
| `03_sample_data_products_customers_sales.png` | Product, customer and sales table data grids (separate images are also acceptable) |
| `04_validation_checks.png` | Validation output, including row counts and zero-row integrity checks |
| `05_aggregate_functions_q1_q5.png` | Q1–Q5 query text and result grids |
| `06_group_by_q6_q10.png` | Q6–Q10 query text and result grids |
| `07_having_q11_q15.png` | Q11–Q15 query text and result grids |
| `08_where_having_aliases_q16_q20.png` | Q16–Q20 query text and result grids |
| `09_business_reports_q21_q25.png` | Q21–Q25 query text and result grids |

If a group of queries does not fit legibly in one screenshot, split it into multiple numbered screenshots. Make sure query text and result columns are readable, and avoid including passwords or unrelated personal information.

## Important distinction
GitHub Actions runs the SQL scripts in a clean MySQL 8.0 environment. Its successful run is automated test evidence, not a screenshot of your local MySQL Workbench. Capture the screenshots above locally and add the image files to this folder before treating the visual evidence as complete.
