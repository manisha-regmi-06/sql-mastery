/*
===============================================================================
  MODULE 02 - LESSON 02: COLUMN ALIASES (AS) AND MATH EXPRESSIONS
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  1. Give output columns friendly names using `AS` (called an Alias).
  2. Perform arithmetic (+, -, *, /, %) directly inside SELECT!
  Note: Aliases only change how the result looks on your screen—they do NOT
  rename the real columns inside the database!
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Renaming Columns with AS
-- Use quotes ONLY if your alias has spaces (e.g., `Student Name`).
-- Single-word snake_case aliases like `student_gpa` don't need quotes.
-- ----------------------------------------------------------------------------
SELECT
    first_name AS 'First Name',
    last_name  AS 'Last Name',
    gpa        AS student_gpa
FROM students;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Doing Math on Columns (Arithmetic Expressions)
-- Suppose the canteen decides to give every student a $5.00 bonus lunch credit!
-- We can preview what their new balance WOULD look like without changing the table.
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    canteen_balance        AS current_balance,
    canteen_balance + 5.00 AS balance_with_bonus
FROM students;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: Percentage & Discount Calculations
-- Suppose today is "20% Off Friday" in the school canteen!
-- Price * 0.80 calculates 80% of the original price (20% discount).
-- ----------------------------------------------------------------------------
SELECT
    item_name,
    price        AS original_price,
    price * 0.20 AS discount_amount,
    price * 0.80 AS friday_sale_price
FROM canteen_menu;


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: Combining Columns Together with Math
-- What would a student's GPA look like if converted roughly to a 100-point scale?
-- (GPA / 4.0) * 100
-- Notice how parentheses control order of operations, just like in math class!
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    gpa,
    (gpa / 4.0) * 100 AS approx_percentage
FROM students;

/*
  EXPLANATION:
  - `(gpa / 4.0) * 100`: Parentheses force division to happen cleanly before
    multiplication; MySQL evaluates this math row by row.
  - `AS approx_percentage`: Gives the calculated column a readable header without
    modifying any stored data in `students`.
*/


-- ----------------------------------------------------------------------------
-- EXAMPLE 5: Watch Out for NULL in Math!
-- Look at student Tyler Nguyen (student_id = 15) in the output above.
-- Tyler's GPA is NULL (unknown). In SQL, `NULL + 5` or `NULL * 100` is STILL NULL!
-- Think of NULL as "mystery box": mystery + 5 = still a mystery!
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    gpa,
    gpa + 0.5 AS boosted_gpa
FROM students;
