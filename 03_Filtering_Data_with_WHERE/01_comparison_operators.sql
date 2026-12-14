/*
===============================================================================
  MODULE 03 - LESSON 01: COMPARISON OPERATORS IN WHERE
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Filter rows using comparison operators:
    =        Equal to (NOTE: single `=`, NOT `==` like Python/JavaScript!)
    != or <> Not equal to (both work in MySQL; <> is standard SQL)
    >        Greater than
    <        Less than
    >=       Greater than or equal to
    <=       Less than or equal to
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Exact Match (=)
-- Find all students in homeroom '8A'.
-- Note: Text values MUST go inside single quotes '8A'. Numbers do NOT!
-- ----------------------------------------------------------------------------
SELECT
    student_id,
    first_name,
    last_name,
    homeroom,
    gpa
FROM students
WHERE homeroom = '8A';


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Not Equal (!= or <>)
-- Find all students where grade_level is NOT 8.
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    grade_level
FROM students
WHERE grade_level <> 8;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: Greater Than / Less Than with Numbers (>=, <)
-- Find students on the High Honor Roll (GPA of 3.75 or higher).
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    grade_level,
    gpa
FROM students
WHERE gpa >= 3.75
ORDER BY gpa DESC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: Comparing Dates
-- Find teachers who were hired BEFORE January 1, 2020.
-- In MySQL, standard dates are written as strings in 'YYYY-MM-DD' format.
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    department,
    hire_date
FROM teachers
WHERE hire_date < '2020-01-01'
ORDER BY hire_date ASC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 5: Comparing Boolean Columns
-- Find all inactive (transferred) students.
-- In MySQL, FALSE is stored as 0 and TRUE is stored as 1.
-- ----------------------------------------------------------------------------
SELECT
    student_id,
    first_name,
    last_name,
    is_active
FROM students
WHERE is_active = FALSE;
