/*
===============================================================================
  MODULE 07 - LESSON 04: COMMON TABLE EXPRESSIONS (CTEs WITH `WITH`)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Write complex multi-step queries that read like clean chapters in a book!
  Syntax:
    WITH
    step_1 AS (
        SELECT ...
    ),
    step_2 AS (
        SELECT ... FROM step_1 ...
    )
    SELECT ... FROM step_2;

  NOTE:
  CTEs only exist for the duration of that single statement—they do not
  create permanent tables in the schema.
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Single CTE — Student Honor Roll + Club Leadership Summary
-- Let's first compute each student's average Spring 2026 score in a CTE,
-- then join it with `students` and filter for 90+ averages!
-- ----------------------------------------------------------------------------
WITH spring_averages AS (
    SELECT
        student_id,
        COUNT(score)         AS graded_courses,
        ROUND(AVG(score), 2) AS spring_avg
    FROM enrollments
    WHERE semester = 'Spring 2026'
      AND score IS NOT NULL
    GROUP BY student_id
)
SELECT
    s.first_name,
    s.last_name,
    s.homeroom,
    sa.graded_courses,
    sa.spring_avg
FROM students AS s
INNER JOIN spring_averages AS sa
    ON s.student_id = sa.student_id
WHERE sa.spring_avg >= 90.00
ORDER BY sa.spring_avg DESC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Chained Multiple CTEs (A Complete Student Dashboard!)
-- Step 1 (`student_scores`): average score across all graded courses.
-- Step 2 (`student_clubs`):  number of clubs joined.
-- Step 3 (`student_spent`):  total canteen spending.
-- Final SELECT: glue all 3 summaries cleanly onto `students`!
-- ----------------------------------------------------------------------------
WITH
student_scores AS (
    SELECT
        student_id,
        ROUND(AVG(score), 2) AS avg_score
    FROM enrollments
    WHERE score IS NOT NULL
    GROUP BY student_id
),
student_clubs AS (
    SELECT
        student_id,
        COUNT(*) AS club_count
    FROM club_members
    GROUP BY student_id
),
student_spent AS (
    SELECT
        student_id,
        SUM(total_amount) AS canteen_spent
    FROM canteen_orders
    GROUP BY student_id
)
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    s.homeroom,
    s.gpa,
    COALESCE(sc.avg_score, 0)              AS avg_course_score,
    COALESCE(cl.club_count, 0)             AS clubs_joined,
    COALESCE(sp.canteen_spent, 0.00)       AS total_canteen_spent
FROM students AS s
LEFT JOIN student_scores AS sc ON s.student_id = sc.student_id
LEFT JOIN student_clubs  AS cl ON s.student_id = cl.student_id
LEFT JOIN student_spent  AS sp ON s.student_id = sp.student_id
WHERE s.is_active = TRUE
ORDER BY s.grade_level DESC, s.gpa DESC;

/*
  LINE-BY-LINE EXPLANATION (Chained Multiple CTEs):
  - `WITH student_scores AS (...)`: Pre-aggregates each student's average course score.
  - `, student_clubs AS (...)`     : Pre-aggregates total clubs joined per student.
  - `, student_spent AS (...)`     : Pre-aggregates total canteen dollars spent per student.
  - Final `SELECT ... LEFT JOIN`   : Joins all three pre-aggregated summaries onto `students`.
  - Why pre-aggregate in CTEs first? Joining `enrollments`, `club_members`, and
    `canteen_orders` all at once BEFORE grouping would multiply rows (causing inflated sums/counts!).
*/
