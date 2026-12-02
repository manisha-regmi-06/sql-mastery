-- ============================================================================
-- FILE: 07_is_null.sql
-- MODULE: 01_SQL_Basics_and_Filtering
-- TOPIC: Handling Missing Values (IS NULL and IS NOT NULL)
-- ============================================================================

USE sql_mastery_db;


-- 1. IS NULL (Find rows where a column is empty/unknown)
SELECT full_name, city, phone
FROM customers
WHERE phone IS NULL;            -- MUST use 'IS NULL' (never '= NULL')
/*
  WHAT THIS QUERY IS ABOUT:
  Finds all customers who do not have a phone number recorded in the database.

  WHY IT IS USED:
  In SQL, NULL means "unknown," not zero or empty text. Because nothing equals an
  unknown value, `WHERE phone = NULL` always fails and returns 0 rows. You must
  always use `IS NULL`.
*/


-- 2. IS NOT NULL (Find rows where a value exists)
SELECT first_name, last_name, job_title, bonus_pct
FROM employees
WHERE bonus_pct IS NOT NULL;    -- Keeps only employees who have a bonus percentage assigned
/*
  WHAT THIS QUERY IS ABOUT:
  Lists employees who are eligible for a bonus (excluding those with NULL bonus_pct).

  WHY IT IS USED:
  Essential for data cleaning and reporting when you only want complete records
  where a specific field has been filled in.
*/


-- 3. Finding the Top-Level Boss (Where manager_id IS NULL)
SELECT first_name, last_name, job_title
FROM employees
WHERE manager_id IS NULL;       -- Only the CEO has no manager above them
/*
  WHAT THIS QUERY IS ABOUT:
  Identifies the head of the company by looking for the employee with no manager.

  WHY IT IS USED:
  In organizational hierarchies, NULL in a parent/manager column marks the root
  node at the very top of the tree.
*/