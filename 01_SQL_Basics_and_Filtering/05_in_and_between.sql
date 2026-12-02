-- ============================================================================
-- FILE: 05_in_and_between.sql
-- MODULE: 01_SQL_Basics_and_Filtering
-- TOPIC: IN, NOT IN, BETWEEN, and NOT BETWEEN
-- ============================================================================

USE sql_mastery_db;


-- 1. IN Operator (Matches ANY value inside a list)
SELECT full_name, city, loyalty_tier
FROM customers
WHERE city IN ('Kathmandu', 'Pokhara', 'Lalitpur'); -- Cleaner shorthand for multiple ORs
/*
  WHAT THIS QUERY IS ABOUT:
  Finds all customers located in Kathmandu, Pokhara, or Lalitpur.

  WHY IT IS USED:
  Writing `city = 'Kathmandu' OR city = 'Pokhara' OR city = 'Lalitpur'` gets
  messy fast. IN makes list checks shorter, easier to read, and easier to edit.
*/


-- 2. NOT IN Operator (Excludes EVERY value inside a list)
SELECT order_id, customer_id, status
FROM orders
WHERE status NOT IN ('Delivered', 'Cancelled'); -- Keeps only 'Pending' and 'Shipped'
/*
  WHAT THIS QUERY IS ABOUT:
  Fetches all open orders that are still in progress (neither Delivered nor Cancelled).

  WHY IT IS USED:
  Lets you exclude multiple statuses at once. (Note: Avoid putting NULL inside a
  NOT IN list, as SQL will return 0 rows due to three-valued logic).
*/


-- 3. BETWEEN Operator on Numbers (Inclusive range: includes BOTH endpoints)
SELECT first_name, last_name, job_title, salary
FROM employees
WHERE salary BETWEEN 70000 AND 100000; -- Equivalent to: salary >= 70000 AND salary <= 100000
/*
  WHAT THIS QUERY IS ABOUT:
  Lists employees earning between $70,000 and $100,000 (including both 70k and 100k).

  WHY IT IS USED:
  BETWEEN is an inclusive range check that reads naturally like plain English
  for salaries, prices, ages, or quantities.
*/


-- 4. BETWEEN Operator on Dates
SELECT order_id, customer_id, order_date, status
FROM orders
WHERE order_date BETWEEN '2024-02-01 00:00:00' AND '2024-04-30 23:59:59';
/*
  WHAT THIS QUERY IS ABOUT:
  Retrieves all orders placed between February 1, 2024 and April 30, 2024.

  WHY IT IS USED:
  Because order_date is a DATETIME column, including `23:59:59` on the end date
  ensures orders placed later in the day on April 30 are not accidentally missed.
*/


-- 5. NOT BETWEEN Operator (Finds values OUTSIDE a range)
SELECT product_name, category, unit_price
FROM products
WHERE unit_price NOT BETWEEN 100 AND 500; -- Keeps products < 100 OR > 500
/*
  WHAT THIS QUERY IS ABOUT:
  Finds budget items under $100 and premium items over $500, skipping mid-range items.

  WHY IT IS USED:
  Useful for spotting extreme low/high outliers outside a normal operating range.
*/