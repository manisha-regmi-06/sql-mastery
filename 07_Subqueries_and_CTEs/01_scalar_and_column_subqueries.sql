/*
===============================================================================
  MODULE 07 - LESSON 01: SCALAR & COLUMN SUBQUERIES
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Use a subquery (a query wrapped in parentheses `(...)`) inside `WHERE` or
  `SELECT`:
    - Scalar Subquery : returns EXACTLY ONE value (1 row, 1 column).
    - Column Subquery : returns a LIST of values (many rows, 1 column) for `IN`.
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Scalar Subquery in WHERE (Above-Average Students)
-- Step 1 (inner query): computes AVG(gpa) across active students.
-- Step 2 (outer query): compares each student's GPA to that single number!
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    homeroom,
    gpa
FROM students
WHERE is_active = TRUE
  AND gpa > (
      SELECT AVG(gpa)
      FROM students
      WHERE is_active = TRUE
  )
ORDER BY gpa DESC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Scalar Subquery in SELECT (Showing How Far Above/Below Average!)
-- Putting a scalar subquery inside SELECT lets us display the school average
-- right next to every student!
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    gpa,
    (SELECT ROUND(AVG(gpa), 2) FROM students WHERE is_active = TRUE) AS school_avg_gpa,
    ROUND(gpa - (SELECT AVG(gpa) FROM students WHERE is_active = TRUE), 2) AS diff_from_avg
FROM students
WHERE is_active = TRUE
  AND gpa IS NOT NULL
ORDER BY diff_from_avg DESC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: Column Subquery with IN (Who Borrowed Fantasy Books?)
-- Inner query gets a list of `book_id`s where genre = 'Fantasy'.
-- Outer query finds students whose `loan` matches ANY of those book_ids.
-- ----------------------------------------------------------------------------
SELECT DISTINCT
    s.student_id,
    s.first_name,
    s.last_name
FROM students AS s
INNER JOIN book_loans AS bl ON s.student_id = bl.student_id
WHERE bl.book_id IN (
    SELECT book_id
    FROM library_books
    WHERE genre = 'Fantasy'
);


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: ALL and ANY Operators
-- Find teachers who earn MORE than ALL teachers in the 'Arts' or 'History' dept.
-- (`> ALL` means greater than the MAXIMUM of that list!)
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    department,
    salary
FROM teachers
WHERE salary > ALL (
    SELECT salary
    FROM teachers
    WHERE department IN ('Arts', 'History')
);
