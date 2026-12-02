-- ============================================================================
-- FILE: 04_logical_operators.sql
-- MODULE: 01_SQL_Basics_and_Filtering
-- TOPIC: Logical Operators (AND, OR, NOT, and Parentheses Precedence)
-- ============================================================================

USE sql_mastery_db;


-- 1. AND Operator (BOTH conditions must be TRUE)
SELECT product_name, category, unit_price, is_active
FROM products
WHERE category = 'Electronics'  -- Condition 1 must be TRUE
  AND unit_price < 500;         -- AND Condition 2 must ALSO be TRUE
/*
  WHAT THIS QUERY IS ABOUT:
  Finds products that belong to 'Electronics' AND cost less than $500.

  WHY IT IS USED:
  AND narrows down search results by requiring every listed condition to pass.
*/


-- 2. OR Operator (AT LEAST ONE condition must be TRUE)
SELECT full_name, city, loyalty_tier
FROM customers
WHERE city = 'Kathmandu'        -- Matches if customer is in Kathmandu...
   OR city = 'Pokhara';         -- ...OR if customer is in Pokhara
/*
  WHAT THIS QUERY IS ABOUT:
  Fetches all customers located in either Kathmandu or Pokhara.

  WHY IT IS USED:
  OR broadens search results when any one of multiple criteria is acceptable.
*/


-- 3. NOT Operator (Reverses/negates a condition)
SELECT product_name, category, is_active
FROM products
WHERE NOT category = 'Electronics'; -- Keeps every product EXCEPT Electronics
/*
  WHAT THIS QUERY IS ABOUT:
  Lists all products outside the Electronics category (Furniture and Accessories).

  WHY IT IS USED:
  NOT flips TRUE to FALSE and FALSE to TRUE, making it easy to exclude entire groups.
*/


-- 4. Combining AND + OR with Parentheses () — CRITICAL PRECEDENCE RULE!
SELECT full_name, city, loyalty_tier
FROM customers
WHERE (city = 'Kathmandu' OR city = 'Lalitpur') -- Parentheses force OR to evaluate first
  AND loyalty_tier = 'Gold';                    -- Then applies AND to the result
/*
  WHAT THIS QUERY IS ABOUT:
  Finds 'Gold' tier customers who live in either Kathmandu or Lalitpur.

  WHY IT IS USED:
  SQL evaluates AND before OR (just like multiplication before addition in math).
  Without parentheses, `city = 'Kathmandu' OR city = 'Lalitpur' AND loyalty_tier = 'Gold'`
  would return ALL Kathmandu customers regardless of tier! Always wrap OR groups in ().
*/