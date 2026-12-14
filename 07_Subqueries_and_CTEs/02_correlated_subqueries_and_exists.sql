/*
===============================================================================
  MODULE 07 - LESSON 02: CORRELATED SUBQUERIES & EXISTS / NOT EXISTS
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  1. Correlated Subquery: an inner query that references a column from the
     OUTER query (runs once for each outer row!).
  2. `EXISTS` / `NOT EXISTS`: checks whether at least 1 matching row exists.
     Bonus: `NOT EXISTS` is SAFER than `NOT IN` when NULLs might exist!
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Correlated Subquery — Above-Average Within THEIR OWN Grade Level!
-- Notice how the inner query uses `s_outer.grade_level`!
-- For a student in grade_level 8, it compares against the grade_level 8 average;
-- for a student in grade_level 7, it compares against the grade_level 7 average.
-- ----------------------------------------------------------------------------
SELECT
    s_outer.grade_level,
    s_outer.first_name,
    s_outer.last_name,
    s_outer.gpa
FROM students AS s_outer
WHERE s_outer.gpa > (
    SELECT AVG(s_inner.gpa)
    FROM students AS s_inner
    WHERE s_inner.grade_level = s_outer.grade_level
      AND s_inner.is_active = TRUE
)
ORDER BY s_outer.grade_level, s_outer.gpa DESC;

/*
  LINE-BY-LINE EXPLANATION (Correlated Subquery):
  - Unlike a regular subquery (which runs once), a correlated subquery references
    `s_outer.grade_level` from the outer query—so MySQL evaluates the inner `AVG`
    relative to each outer student's own `grade_level`.
  - Outer `WHERE s_outer.gpa > (...)` keeps only students beating their own grade's average.
*/


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: EXISTS — Students Who Have Placed at Least One Canteen Order
-- Notice `SELECT 1` inside EXISTS: MySQL doesn't care what column you select
-- inside EXISTS—it stops as soon as it finds the VERY FIRST matching row!
-- ----------------------------------------------------------------------------
SELECT
    s.student_id,
    s.first_name,
    s.last_name
FROM students AS s
WHERE EXISTS (
    SELECT 1
    FROM canteen_orders AS co
    WHERE co.student_id = s.student_id
)
ORDER BY s.student_id;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: NOT EXISTS — Students Who Have NEVER Borrowed a Library Book!
-- Safer and often cleaner than `NOT IN`!
-- ----------------------------------------------------------------------------
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    s.homeroom
FROM students AS s
WHERE s.is_active = TRUE
  AND NOT EXISTS (
      SELECT 1
      FROM book_loans AS bl
      WHERE bl.student_id = s.student_id
  )
ORDER BY s.student_id;
