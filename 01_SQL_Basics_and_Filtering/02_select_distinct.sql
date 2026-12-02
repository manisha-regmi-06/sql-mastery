-- ============================================================================
-- FILE: 02_select_distinct.sql
-- MODULE: 01_SQL_Basics_and_Filtering
-- TOPIC: SELECT DISTINCT (Removing Duplicate Values)
-- ============================================================================

USE sql_mastery_db;


-- 1. Single-Column DISTINCT
SELECT DISTINCT city            -- Removes duplicate city names from the result
FROM customers;
/*
  WHAT THIS QUERY IS ABOUT:
  Lists every unique city where our customers are located (each city appears once).

  WHY IT IS USED:
  Multiple customers live in Kathmandu and Pokhara. DISTINCT collapses duplicates
  so you get a clean list of unique locations.
*/


-- 2. Multi-Column DISTINCT (Unique pairs/combinations)
SELECT DISTINCT 
    city,                       -- Evaluates uniqueness across the COMBINATION of (city + loyalty_tier)
    loyalty_tier
FROM customers;
/*
  WHAT THIS QUERY IS ABOUT:
  Returns every unique pair of city and loyalty tier across all customers.

  WHY IT IS USED:
  When multiple columns follow DISTINCT, a row is only removed if ALL selected
  columns match another row (e.g., 'Kathmandu' appears twice if one client is
  'Platinum' and another is 'Silver').
*/


-- 3. Auditing unique categories or status values in a table
SELECT DISTINCT status AS Order_Status
FROM orders;
/*
  WHAT THIS QUERY IS ABOUT:
  Displays every unique order status currently stored in the 'orders' table.

  WHY IT IS USED:
  Essential for exploring unfamiliar datasets so you know the exact spelling and
  capitalization of statuses before writing WHERE filters.
*/