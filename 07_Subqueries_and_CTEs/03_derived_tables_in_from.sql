/*
===============================================================================
  MODULE 07 - LESSON 03: DERIVED TABLES (SUBQUERIES IN THE FROM CLAUSE)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  You can treat the result of ANY query as a temporary table inside `FROM (...)`!
  RULE IN MYSQL: Every derived table MUST be given an alias (`AS my_table`)!

  Why use a Derived Table?
  You CANNOT write `AVG(SUM(total_amount))` directly—SQL doesn't allow
  nesting two aggregate functions! Instead:
    - Inner query calculates `SUM(total_amount)` per student.
    - Outer query calculates `AVG(...)` over those student totals!
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Average Total Spending Per Canteen Customer
-- Step 1 (derived table `student_totals`): total spent by each student.
-- Step 2 (outer query): average, min, and max across those student totals!
-- ----------------------------------------------------------------------------
SELECT
    COUNT(*)                        AS ordering_students,
    ROUND(AVG(total_spent), 2)      AS avg_spent_per_student,
    MAX(total_spent)                AS biggest_spender_total
FROM (
    SELECT
        student_id,
        SUM(total_amount) AS total_spent
    FROM canteen_orders
    GROUP BY student_id
) AS student_totals;  -- <-- Alias is MANDATORY in MySQL!


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Joining a Derived Table Back to `students`
-- Show each student's average score across all courses, alongside their GPA!
-- ----------------------------------------------------------------------------
SELECT
    s.first_name,
    s.last_name,
    s.gpa,
    scores_summary.courses_graded,
    scores_summary.avg_course_score
FROM students AS s
INNER JOIN (
    SELECT
        student_id,
        COUNT(score)         AS courses_graded,
        ROUND(AVG(score), 2) AS avg_course_score
    FROM enrollments
    WHERE score IS NOT NULL
    GROUP BY student_id
) AS scores_summary
    ON s.student_id = scores_summary.student_id
ORDER BY scores_summary.avg_course_score DESC;
