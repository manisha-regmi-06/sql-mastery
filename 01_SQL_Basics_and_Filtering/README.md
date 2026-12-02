# 01 — SQL Basics and Filtering

This module covers the essential building blocks of querying and filtering data in SQL—from fetching specific columns and eliminating duplicates to filtering rows with comparison, logical, range, wildcard, and `NULL` operators, sorting results, paginating outputs, and writing conditional `CASE` logic.

All queries in this module run on the **`sql_mastery_db`** practice database created in `00_Master_Database/`. Built for **MySQL 8.0+**.

---

## Files in This Folder

| File | SQL Concepts Covered | What You Will Learn |
| :--- | :--- | :--- |
| `01_select.sql` | `SELECT *`, specific columns, `AS` (aliases), arithmetic, literal values | Every way to fetch, rename, calculate, and label columns in a `SELECT` clause |
| `02_select_distinct.sql` | `SELECT DISTINCT` (single-column & multi-column) | How to remove duplicate rows and inspect unique value combinations |
| `03_where_comparison.sql` | `WHERE`, `=`, `!=`, `<>`, `>`, `<`, `>=`, `<=` | Filtering text, numbers, dates, and column-to-column comparisons |
| `04_logical_operators.sql` | `AND`, `OR`, `NOT`, `()` parentheses | Combining multiple filter conditions and controlling operator precedence |
| `05_in_and_between.sql` | `IN`, `NOT IN`, `BETWEEN`, `NOT BETWEEN` | Matching against lists of values and inclusive numeric or date ranges |
| `06_like_and_wildcards.sql` | `LIKE`, `NOT LIKE`, `%`, `_` | Searching partial text patterns with multi-character and single-character wildcards |
| `07_is_null.sql` | `IS NULL`, `IS NOT NULL` | Finding or excluding missing values safely without falling into the `= NULL` trap |
| `08_order_by.sql` | `ORDER BY`, `ASC`, `DESC`, multi-column & alias sorting | Sorting query results alphabetically, numerically, and chronologically |
| `09_limit_offset_top.sql` | `LIMIT`, `OFFSET` (plus PostgreSQL & SQL Server notes) | Restricting row counts for "Top N" queries and page-by-page pagination |
| `10_case_expressions.sql` | Searched `CASE WHEN`, Simple `CASE`, `ELSE`, `END` | Creating dynamic categories and `IF / THEN / ELSE` logic directly inside queries |

---

## Key Rules & Common Pitfalls Covered

* **Operator Precedence (`AND` vs. `OR`):** SQL evaluates `AND` before `OR`. Always wrap `OR` condition groups in parentheses `()` when combining them with `AND` (covered in `04_logical_operators.sql`).
* **`BETWEEN` Is Inclusive:** `WHERE salary BETWEEN 70000 AND 100000` includes both `70000` and `100000`. When filtering `DATETIME` columns, include `23:59:59` on the end date so late-day records are not missed (`05_in_and_between.sql`).
* **Never Use `= NULL`:** Because `NULL` represents an unknown value, `WHERE phone = NULL` always evaluates to unknown and returns 0 rows. Always use `IS NULL` or `IS NOT NULL` (`07_is_null.sql`).
* **SQL Execution Order (`SELECT` → `ORDER BY`):** Because `ORDER BY` runs *after* `SELECT`, you can sort directly by a column alias defined in your `SELECT` list (`08_order_by.sql`).

---

## How to Practice

1. Ensure **`sql_mastery_db`** is created and populated from `00_Master_Database/`.
2. Open the `.sql` scripts in numerical order (`01_select.sql` → `10_case_expressions.sql`) inside **MySQL Workbench**.
3. Read the inline `--` comments and the `/* WHAT THIS QUERY IS ABOUT / WHY IT IS USED */` summary block beneath each query, then execute each query individually (`Ctrl + Enter`) to inspect the output.