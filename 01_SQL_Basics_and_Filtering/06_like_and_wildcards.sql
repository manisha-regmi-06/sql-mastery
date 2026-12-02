-- ============================================================================
-- FILE: 06_like_and_wildcards.sql
-- MODULE: 01_SQL_Basics_and_Filtering
-- TOPIC: LIKE, NOT LIKE, and Wildcards (% and _)
-- ============================================================================

USE sql_mastery_db;


-- 1. Starts With Pattern ('text%')
SELECT product_id, sku, product_name
FROM products
WHERE sku LIKE 'ELEC-%';        -- '%' matches zero, one, or any number of characters
/*
  WHAT THIS QUERY IS ABOUT:
  Finds all products whose SKU code begins with 'ELEC-'.

  WHY IT IS USED:
  The percent wildcard (%) represents "anything after this point," making it ideal
  for prefix searches like SKU codes, area codes, or names starting with 'A'.
*/


-- 2. Ends With Pattern ('%text')
SELECT full_name, email
FROM customers
WHERE email LIKE '%@himtech.com'; -- Matches anything ending with '@himtech.com'
/*
  WHAT THIS QUERY IS ABOUT:
  Finds customers whose email address ends with the domain '@himtech.com'.

  WHY IT IS USED:
  Putting '%' at the start matches any prefix, which is great for filtering by
  email domain, file extension ('.pdf'), or last name suffixes.
*/


-- 3. Contains Pattern ('%text%')
SELECT product_name, category, unit_price
FROM products
WHERE product_name LIKE '%Laptop%'; -- '%' on both sides matches 'Laptop' anywhere in the text
/*
  WHAT THIS QUERY IS ABOUT:
  Finds any product with the word 'Laptop' anywhere in its name (e.g., 'ProBook Laptop 15"'
  and 'Laptop Aluminum Stand').

  WHY IT IS USED:
  Works like a keyword search bar—finds matches at the beginning, middle, or end.
*/


-- 4. Single-Character Wildcard ('_')
SELECT sku, product_name
FROM products
WHERE sku LIKE 'OFFC-30_';      -- '_' matches EXACTLY ONE character (301, 302, 303, 304)
/*
  WHAT THIS QUERY IS ABOUT:
  Finds products whose SKU starts with 'OFFC-30' followed by any single character.

  WHY IT IS USED:
  Unlike '%', the underscore (_) enforces an exact character length—useful for
  fixed-length codes, serial numbers, or patterns like 5-letter names ('_____').
*/


-- 5. NOT LIKE (Excludes a text pattern)
SELECT first_name, last_name, job_title
FROM employees
WHERE job_title NOT LIKE '%Manager%'
  AND job_title NOT LIKE '%Director%'
  AND job_title NOT LIKE '%Chief%'
  AND job_title NOT LIKE '%VP%';
/*
  WHAT THIS QUERY IS ABOUT:
  Lists individual contributors by excluding titles containing Manager, Director, Chief, or VP.

  WHY IT IS USED:
  NOT LIKE filters out rows matching a text pattern when you want everything else.
*/