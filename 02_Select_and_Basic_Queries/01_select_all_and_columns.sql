/*
===============================================================================
  MODULE 02 - LESSON 01: SELECT ALL (*) AND SPECIFIC COLUMNS
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Learn how to ask MySQL to show us rows and columns from a table.
  Think of SELECT as choosing which columns of a spreadsheet you want to see,
  and FROM as choosing which spreadsheet tab to open.
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: SELECT * (The "Show Me Everything" Wildcard)
-- The asterisk (*) means "ALL columns".
-- Good for exploring a small table for the first time!
-- ----------------------------------------------------------------------------
SELECT *
FROM students;

-- Let's try the same thing on our canteen menu!
SELECT *
FROM canteen_menu;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Selecting Specific Columns (Recommended Best Practice!)
-- Instead of *, list only the exact columns you need, separated by commas.
-- Why? On real-world tables with 50 columns and millions of rows, SELECT *
-- wastes memory and slows everything down.
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    grade_level,
    homeroom
FROM students;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: Column Order Doesn't Have to Match the Table!
-- You can ask for columns in any order you like, and even repeat one if needed.
-- ----------------------------------------------------------------------------
SELECT
    homeroom,
    last_name,
    first_name,
    gpa
FROM students;


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: Selecting Literal Values (SQL as a Quick Calculator / Echo)
-- You don't even NEED a FROM table if you just want MySQL to print a value!
-- ----------------------------------------------------------------------------
SELECT 'Welcome to Pixel High School SQL Class!' AS class_greeting;
SELECT 12 * 8 AS multiplication_check;


-- ----------------------------------------------------------------------------
-- PRACTICE EXERCISE:
-- Retrieve ONLY `title`, `author`, and `copies_available` from `library_books`.
-- ----------------------------------------------------------------------------
SELECT
    title,
    author,
    copies_available
FROM library_books;
