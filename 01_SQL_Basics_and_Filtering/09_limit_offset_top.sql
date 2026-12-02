-- ============================================================================
-- FILE: 09_limit_offset_top.sql
-- MODULE: 01_SQL_Basics_and_Filtering
-- TOPIC: Limiting Rows & Pagination (LIMIT and OFFSET)
-- ============================================================================

USE sql_mastery_db;


-- 1. Top-N Query using ORDER BY + LIMIT
SELECT first_name, last_name, job_title, salary
FROM employees
ORDER BY salary DESC            -- First sort from highest to lowest salary
LIMIT 3;                        -- Then keep only the top 3 rows
/*
  WHAT THIS QUERY IS ABOUT:
  Returns the 3 highest-paid employees in the company.

  WHY IT IS USED:
  LIMIT restricts how many rows are returned. Combined with ORDER BY, it powers
  "Top 5 products," "Latest 10 orders," or "Highest earners" queries.
*/


-- 2. Pagination using LIMIT + OFFSET
SELECT order_id, customer_id, order_date, status
FROM orders
ORDER BY order_date DESC
LIMIT 3 OFFSET 3;               -- Skips the first 3 rows (Page 1), then returns the next 3 rows (Page 2)
/*
  WHAT THIS QUERY IS ABOUT:
  Fetches rows 4, 5, and 6 of the most recent orders (simulating Page 2 of a web table).

  WHY IT IS USED:
  Apps and websites use `LIMIT page_size OFFSET skip_count` to load data in pages
  instead of loading thousands of rows all at once.

  DIALECT NOTE:
  - MySQL & PostgreSQL: `LIMIT 3 OFFSET 3`
  - SQL Server: `SELECT TOP 3 ...` (for Top-N) or `OFFSET 3 ROWS FETCH NEXT 3 ROWS ONLY`
*/