-- ============================================================================
-- FILE: 03_where_comparison.sql
-- MODULE: 01_SQL_Basics_and_Filtering
-- TOPIC: WHERE Clause & All Comparison Operators (=, !=, <>, >, <, >=, <=)
-- ============================================================================

USE sql_mastery_db;


-- 1. Equal to (=)
SELECT full_name, city, loyalty_tier
FROM customers
WHERE city = 'Kathmandu';       -- '=' matches exact text (wrapped in single quotes)
/*
  WHAT THIS QUERY IS ABOUT:
  Fetches only customers whose city is 'Kathmandu'.

  WHY IT IS USED:
  The '=' operator filters for exact matches on text, numbers, or dates.
*/


-- 2. Not Equal to (!= and <>)
SELECT order_id, customer_id, status
FROM orders
WHERE status != 'Cancelled';    -- '!=' excludes 'Cancelled' ('<>' is the ISO standard equivalent)
/*
  WHAT THIS QUERY IS ABOUT:
  Returns all active/valid orders by excluding any order marked as 'Cancelled'.

  WHY IT IS USED:
  Both '!=' and '<>' work identically in MySQL to filter out one unwanted value.
*/


-- 3. Greater Than (>)
SELECT product_name, category, unit_price
FROM products
WHERE unit_price > 300;         -- '>' strictly excludes 300.00; only items above 300 match
/*
  WHAT THIS QUERY IS ABOUT:
  Lists all products priced strictly above $300.

  WHY IT IS USED:
  Used to isolate high-value items, large transactions, or quantities above a threshold.
*/


-- 4. Greater Than or Equal To (>=)
SELECT first_name, last_name, job_title, salary
FROM employees
WHERE salary >= 90000;          -- '>=' includes 90000.00 AND anything higher
/*
  WHAT THIS QUERY IS ABOUT:
  Fetches employees earning $90,000 or more.

  WHY IT IS USED:
  Inclusive lower-bound check—ensures borderline values (like exactly 90,000) are included.
*/


-- 5. Less Than (<)
SELECT product_name, stock_quantity
FROM products
WHERE stock_quantity < 20;      -- '<' strictly finds items with stock from 0 to 19
/*
  WHAT THIS QUERY IS ABOUT:
  Identifies products with fewer than 20 units left in stock.

  WHY IT IS USED:
  Helps operations teams spot low-inventory items that need to be reordered soon.
*/


-- 6. Less Than or Equal To (<=) on Dates
SELECT first_name, last_name, hire_date
FROM employees
WHERE hire_date <= '2021-06-01'; -- Dates use 'YYYY-MM-DD' format; earlier dates are "smaller"
/*
  WHAT THIS QUERY IS ABOUT:
  Finds founding/early employees hired on or before June 1, 2021.

  WHY IT IS USED:
  SQL compares dates chronologically, making '<=' ideal for finding records up to a cutoff date.
*/


-- 7. Comparing two columns in the same row
SELECT product_name, unit_price, cost_price
FROM products
WHERE unit_price <= cost_price; -- Compares column-to-column instead of column-to-constant
/*
  WHAT THIS QUERY IS ABOUT:
  Checks if any product is being sold at or below its wholesale cost price.

  WHY IT IS USED:
  WHERE isn't limited to fixed numbers—you can compare two columns in the same row
  to catch pricing mistakes or anomalies.
*/