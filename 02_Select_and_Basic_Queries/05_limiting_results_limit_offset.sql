/*
===============================================================================
  MODULE 02 - LESSON 05: LIMIT AND OFFSET (TOP-N & PAGINATION)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Real school databases can have thousands of students!
  - `LIMIT n` tells MySQL: "Stop after giving me n rows."
  - `OFFSET m` tells MySQL: "Skip the first m rows, then start showing results."
  Together, LIMIT + OFFSET is how websites create "Page 1, Page 2, Page 3"!
  (Note: SQL Server uses `SELECT TOP`, but MySQL uses `LIMIT` at the end.)
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Top 3 Highest GPAs (Leaderboard!)
-- ALWAYS pair LIMIT with ORDER BY when asking for "Top N".
-- Without ORDER BY, you just get 3 random rows!
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    grade_level,
    gpa
FROM students
ORDER BY gpa DESC
LIMIT 3;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Cheapest 4 Items on the Canteen Menu
-- ----------------------------------------------------------------------------
SELECT
    item_name,
    category,
    price
FROM canteen_menu
ORDER BY price ASC
LIMIT 4;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: Using OFFSET to Skip Rows ("Who came in 2nd and 3rd?")
-- Skip the #1 highest-paid teacher (OFFSET 1), then show the next 2 (LIMIT 2).
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    department,
    salary
FROM teachers
ORDER BY salary DESC
LIMIT 2 OFFSET 1;


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: Pagination Like an App (5 Students Per Page)
-- Page 1: LIMIT 5 OFFSET 0  (rows 1-5)
-- Page 2: LIMIT 5 OFFSET 5  (rows 6-10)
-- Page 3: LIMIT 5 OFFSET 10 (rows 11-15)
-- Formula: OFFSET = (page_number - 1) * page_size
-- ----------------------------------------------------------------------------
SELECT
    student_id,
    first_name,
    last_name,
    homeroom
FROM students
ORDER BY student_id ASC
LIMIT 5 OFFSET 5;

/*
  LINE-BY-LINE EXPLANATION (Pagination):
  - `ORDER BY student_id ASC`: Ensures a consistent, deterministic row order before
                               slicing (without ORDER BY, pages can shuffle).
  - `OFFSET 5`               : Skips the first 5 rows (Page 1: IDs 1..5).
  - `LIMIT 5`                : Returns the next 5 rows (Page 2: IDs 6..10).
*/
