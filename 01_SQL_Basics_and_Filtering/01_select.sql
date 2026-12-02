-- ============================================================================
-- FILE: 01_select.sql
-- MODULE: 01_SQL_Basics_and_Filtering
-- TOPIC: SELECT Statement (All Variations: *, Columns, Aliases, Math, Literals)
-- ============================================================================

USE sql_mastery_db;


-- 1. SELECT * (Select ALL columns and ALL rows from a table)
SELECT *                        -- '*' is a wildcard meaning "every column in the table"
FROM departments;
/*
  WHAT THIS QUERY IS ABOUT:
  Fetches every column and every row from the 'departments' table.

  WHY IT IS USED:
  Ideal during exploration when you want to quickly see all columns and sample
  rows inside a table without typing every column name manually.
*/


-- 2. SELECT specific columns (Comma-separated column list)
SELECT 
    first_name,                 -- Fetches only first_name
    last_name,                  -- Fetches only last_name
    job_title,                  -- Fetches only job_title
    salary                      -- Fetches only salary
FROM employees;
/*
  WHAT THIS QUERY IS ABOUT:
  Retrieves only the 4 specified columns for all employees in the exact order listed.

  WHY IT IS USED:
  In real applications, tables can have 50+ columns. Selecting only the columns you
  need reduces network traffic, speeds up queries, and hides unnecessary data.
*/


-- 3. SELECT with Column Aliases (AS) to rename output headers
SELECT 
    product_name AS Item_Name,              -- Renames column header to 'Item_Name'
    category     AS Product_Category,       -- AS is optional in MySQL, but recommended for clarity
    unit_price   AS `Selling Price (USD)`   -- Backticks (` `) allow spaces/symbols in alias names
FROM products;
/*
  WHAT THIS QUERY IS ABOUT:
  Displays product columns using custom, human-readable column headers.

  WHY IT IS USED:
  Database column names use underscores (like unit_price). Aliases let you format
  clean report headers without renaming the underlying table columns.
*/


-- 4. SELECT with Arithmetic Expressions (+, -, *, /)
SELECT 
    product_name,
    unit_price,
    cost_price,
    unit_price - cost_price AS Profit_Per_Unit,                 -- Subtraction (-)
    unit_price * stock_quantity AS Total_Inventory_Retail_Value -- Multiplication (*)
FROM products;
/*
  WHAT THIS QUERY IS ABOUT:
  Computes per-unit profit and total retail inventory value dynamically per row.

  WHY IT IS USED:
  You don't need to store calculated numbers in a table when SQL can compute
  them accurately on the fly using +, -, *, and /.
*/


-- 5. SELECT with Literal Values (Constants / Static Columns)
SELECT 
    full_name,
    city,
    'Active B2B Client' AS Account_Type -- Adds a static text column to every returned row
FROM customers;
/*
  WHAT THIS QUERY IS ABOUT:
  Attaches a fixed text label ('Active B2B Client') alongside each customer's name and city.

  WHY IT IS USED:
  Useful when exporting data or tagging rows with a label before combining multiple
  tables together later.
*/