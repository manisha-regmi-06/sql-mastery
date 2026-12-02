cat << 'EOF' > README.md
# SQL Mastery: Beginner to Advanced (MySQL 8.0+)

A structured, hands-on SQL curriculum and practice repository designed to take learners from **zero SQL knowledge** to **advanced query optimization and database engineering**. Built for **MySQL 8.0+**.

Every module is organized progressively, with standalone `.sql` files for individual commands and concepts. Every query runs on a single unified relational database (`sql_mastery_db`) and includes beginner-friendly inline notes explaining **what each element does** and **why it is used**.

---

## Repository Structure & Curriculum Map

| Folder | Module Topic | Key Concepts Covered |
| :--- | :--- | :--- |
| **`00_Master_Database/`** | **Practice Database Setup** | Relational schema (`DDL`), sample dataset (`DML`), primary/foreign keys, constraints, and edge cases |
| **`01_SQL_Basics_and_Filtering/`** | **SQL Basics & Filtering** | `SELECT`, `DISTINCT`, `WHERE`, comparison operators, `AND`/`OR`/`NOT`, `IN`, `BETWEEN`, `LIKE`, `IS NULL`, `ORDER BY`, `LIMIT`/`OFFSET`, `CASE` |
| **`02_Aggregation_and_Grouping/`** | **Aggregation & Grouping** | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING`, `ROLLUP`, `GROUPING()` |
| **`03_Joins_and_Set_Operations/`** | **Joins & Set Operations** | `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `FULL OUTER JOIN`, `CROSS JOIN`, `SELF JOIN`, `UNION`, `UNION ALL`, `INTERSECT`, `EXCEPT` |
| **`04_Built_In_Functions/`** | **Built-In Functions** | String functions, numeric math functions, date/time functions, `COALESCE`/`NULLIF`, `CAST`/`CONVERT` |
| **`05_Subqueries_and_CTEs/`** | **Subqueries & CTEs** | Scalar, multi-row, and correlated subqueries, `EXISTS`/`NOT EXISTS`, derived tables, `WITH` (CTEs), `WITH RECURSIVE` |
| **`06_Window_Functions/`** | **Window Functions** | `OVER()`, `PARTITION BY`, `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()`, `NTILE()`, `LAG()`, `LEAD()`, running totals, window frames |
| **`07_Data_Definition_DDL/`** | **Data Definition (DDL)** | `CREATE DATABASE`, data types, `CREATE TABLE`, constraints, `ALTER TABLE`, `DROP`, `TRUNCATE` |
| **`08_Data_Manipulation_DML/`** | **Data Manipulation (DML)** | `INSERT`, `UPDATE`, `DELETE`, upserts (`ON DUPLICATE KEY UPDATE`), returning modified records |
| **`09_Views_Indexes_and_Programmability/`** | **Views, Indexes & Programmability** | Views, indexes, stored procedures, user-defined functions, triggers |
| **`10_Transactions_Security_and_Optimization/`** | **Transactions, Security & Tuning** | `START TRANSACTION`, `COMMIT`, `ROLLBACK`, isolation levels, `GRANT`/`REVOKE`, `EXPLAIN`, logical order of execution |

---

## Practice Database Architecture (`sql_mastery_db`)

All queries across Modules **01 through 10** operate on the same 6-table E-Commerce & HR Operations schema located in `00_Master_Database/`:

```text
departments ──< employees (self-referencing manager_id)
                    │
customers   ──< orders ──< order_items >── products
