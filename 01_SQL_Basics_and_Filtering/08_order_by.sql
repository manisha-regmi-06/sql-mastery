-- ============================================================================
-- FILE: 08_order_by.sql
-- MODULE: 01_SQL_Basics_and_Filtering
-- TOPIC: Sorting Results (ORDER BY, ASC, DESC, Multi-Column & Alias Sorting)
-- ============================================================================

USE sql_mastery_db;


-- 1. Ascending Sort (ASC — Default: A to Z, lowest to highest, oldest to newest)
SELECT full_name, city, signup_date
FROM customers
ORDER BY full_name ASC;         -- ASC is default (even if omitted), shown here for clarity
/*
  WHAT THIS QUERY IS ABOUT:
  Sorts all customers alphabetically from A to Z by their full_name.

  WHY IT IS USED:
  Without ORDER BY, SQL returns rows in no guaranteed order. ASC organizes text
  alphabetically and numbers from smallest to largest.
*/


-- 2. Descending Sort (DESC — Z to A, highest to lowest, newest to oldest)
SELECT first_name, last_name, job_title, salary
FROM employees
ORDER BY salary DESC;           -- DESC sorts from highest salary down to lowest salary
/*
  WHAT THIS QUERY IS ABOUT:
  Ranks all employees from highest-paid to lowest-paid.

  WHY IT IS USED:
  DESC is used for leaderboards, most recent orders, and ranking highest values first.
*/


-- 3. Multi-Column Sorting (Sort by Column A first, then break ties with Column B)
SELECT product_name, category, unit_price
FROM products
ORDER BY 
    category ASC,               -- Step 1: Groups categories alphabetically (Accessories -> Electronics -> Furniture)
    unit_price DESC;            -- Step 2: Within each category, sorts highest price first
/*
  WHAT THIS QUERY IS ABOUT:
  Sorts products alphabetically by category, and orders items within each category
  from most expensive to cheapest.

  WHY IT IS USED:
  Multi-column sorting creates structured, grouped reports where ties in the primary
  sort column are neatly ordered by a secondary column.
*/


-- 4. Sorting by a Calculated Column Alias
SELECT 
    product_name,
    unit_price,
    cost_price,
    unit_price - cost_price AS Profit_Per_Unit
FROM products
ORDER BY Profit_Per_Unit DESC;  -- ORDER BY runs AFTER SELECT, so it can use column aliases!
/*
  WHAT THIS QUERY IS ABOUT:
  Calculates profit per unit for every product and sorts from most profitable to least.

  WHY IT IS USED:
  Because ORDER BY is evaluated after SELECT in SQL's execution order, you can sort
  directly by an alias name without repeating the math formula.
*/