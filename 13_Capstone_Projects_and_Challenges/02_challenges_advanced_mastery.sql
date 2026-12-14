/*
===============================================================================
  MODULE 13 - CAPSTONE SET 2: ADVANCED MASTERY CHALLENGES
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Solve real analytical problems using CTEs, Correlated Subqueries,
  Window Functions (`DENSE_RANK`, `LAG`, running sums), and Recursive CTEs!
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- CHALLENGE 1: Top Scorer(s) in EACH Course in 'Fall 2025' (Handles Ties!)
-- ----------------------------------------------------------------------------
WITH fall_ranked AS (
    SELECT
        c.course_code,
        c.course_name,
        CONCAT(s.first_name, ' ', s.last_name) AS student_name,
        e.score,
        DENSE_RANK() OVER (
            PARTITION BY c.course_id
            ORDER BY e.score DESC
        ) AS rnk
    FROM enrollments AS e
    INNER JOIN courses  AS c ON e.course_id  = c.course_id
    INNER JOIN students AS s ON e.student_id = s.student_id
    WHERE e.semester = 'Fall 2025'
      AND e.score IS NOT NULL
)
SELECT course_code, course_name, student_name, score
FROM fall_ranked
WHERE rnk = 1
ORDER BY course_code;


-- ----------------------------------------------------------------------------
-- CHALLENGE 2: Most Improved Student in 'CS-801' (Fall 2025 -> Spring 2026)
-- Use `LAG()` to compare Spring 2026 against Fall 2025!
-- ----------------------------------------------------------------------------
WITH cs801_progress AS (
    SELECT
        CONCAT(s.first_name, ' ', s.last_name) AS student_name,
        e.semester,
        e.score,
        LAG(e.score) OVER (
            PARTITION BY e.student_id
            ORDER BY e.enrolled_date ASC
        ) AS prev_score
    FROM enrollments AS e
    INNER JOIN students AS s ON e.student_id = s.student_id
    INNER JOIN courses  AS c ON e.course_id  = c.course_id
    WHERE c.course_code = 'CS-801'
)
SELECT
    student_name,
    prev_score         AS fall_2025_score,
    score              AS spring_2026_score,
    score - prev_score AS improvement_points
FROM cs801_progress
WHERE prev_score IS NOT NULL
ORDER BY improvement_points DESC;


-- ----------------------------------------------------------------------------
-- CHALLENGE 3: Running Percentage of Total Canteen Revenue!
-- Which items generate the bulk of canteen revenue? (Pareto / 80-20 analysis!)
-- ----------------------------------------------------------------------------
WITH item_revenue AS (
    SELECT
        cm.item_name,
        SUM(co.total_amount) AS revenue
    FROM canteen_orders AS co
    INNER JOIN canteen_menu AS cm ON co.item_id = cm.item_id
    GROUP BY cm.item_id, cm.item_name
)
SELECT
    item_name,
    revenue,
    SUM(revenue) OVER (ORDER BY revenue DESC) AS cumulative_revenue,
    ROUND(
        100.0 * SUM(revenue) OVER (ORDER BY revenue DESC) / SUM(revenue) OVER (),
        1
    ) AS cumulative_pct
FROM item_revenue
ORDER BY revenue DESC;


-- ----------------------------------------------------------------------------
-- CHALLENGE 4: Students Who Scored ABOVE Average in EVERY Course They Took!
-- (No course score below that course's average!)
-- ----------------------------------------------------------------------------
WITH course_avgs AS (
    SELECT
        e.student_id,
        e.course_id,
        e.score,
        AVG(e.score) OVER (PARTITION BY e.course_id) AS course_avg
    FROM enrollments AS e
    WHERE e.score IS NOT NULL
)
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    COUNT(*)                               AS graded_enrollments
FROM course_avgs AS ca
INNER JOIN students AS s ON ca.student_id = s.student_id
GROUP BY s.student_id, student_name
HAVING MIN(ca.score - ca.course_avg) > 0;

/*
  EXPLANATION (Why `HAVING MIN(ca.score - ca.course_avg) > 0` Works):
  - `course_avgs` computes each course's average alongside each student's score.
  - `ca.score - ca.course_avg` is positive when the student beat the course average,
    and negative/zero if they scored at or below average.
  - If the *smallest* (`MIN`) difference across ALL of a student's courses is still
    `> 0`, then EVERY single score they earned was strictly above that course's average!
*/


-- ----------------------------------------------------------------------------
-- CHALLENGE 5: Complete Student 360° Report Using Chained CTEs
-- Combine each active student's:
--   - GPA & Homeroom
--   - Course Count & Average Score
--   - Clubs Joined
--   - Unreturned Books Count
--   - Total Canteen Spent
-- ----------------------------------------------------------------------------
WITH
course_stats AS (
    SELECT student_id, COUNT(*) AS courses_taken, ROUND(AVG(score), 1) AS avg_score
    FROM enrollments
    GROUP BY student_id
),
club_stats AS (
    SELECT student_id, COUNT(*) AS clubs_joined
    FROM club_members
    GROUP BY student_id
),
open_loans AS (
    SELECT student_id, COUNT(*) AS books_still_out
    FROM book_loans
    WHERE return_date IS NULL
    GROUP BY student_id
),
canteen_stats AS (
    SELECT student_id, SUM(total_amount) AS total_spent
    FROM canteen_orders
    GROUP BY student_id
)
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    s.grade_level,
    s.homeroom,
    s.gpa,
    COALESCE(cs.courses_taken, 0)          AS courses_taken,
    cs.avg_score,
    COALESCE(cl.clubs_joined, 0)           AS clubs_joined,
    COALESCE(ol.books_still_out, 0)        AS books_still_out,
    COALESCE(cn.total_spent, 0.00)         AS canteen_spent
FROM students AS s
LEFT JOIN course_stats  AS cs ON s.student_id = cs.student_id
LEFT JOIN club_stats    AS cl ON s.student_id = cl.student_id
LEFT JOIN open_loans    AS ol ON s.student_id = ol.student_id
LEFT JOIN canteen_stats AS cn ON s.student_id = cn.student_id
WHERE s.is_active = TRUE
ORDER BY s.grade_level DESC, s.gpa DESC;
