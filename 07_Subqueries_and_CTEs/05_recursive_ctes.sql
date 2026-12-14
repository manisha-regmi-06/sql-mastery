/*
===============================================================================
  MODULE 07 - LESSON 05: RECURSIVE CTEs (`WITH RECURSIVE`)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  A Recursive CTE calls ITSELF to build results step by step!
  Every Recursive CTE has 2 parts glued by `UNION ALL`:
    1. Anchor Member    : the starting row(s).
    2. Recursive Member : adds the next row(s) until a `WHERE` stop condition!
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Generating a Sequence of Numbers (1 to 10)
-- Think of this like a `for i in range(1, 11)` loop in Python!
-- ----------------------------------------------------------------------------
WITH RECURSIVE number_line AS (
    -- Anchor: start at 1
    SELECT 1 AS n

    UNION ALL

    -- Recursive step: add 1 until we reach 10
    SELECT n + 1
    FROM number_line
    WHERE n < 10
)
SELECT
    n,
    n * n AS squared
FROM number_line;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Generating a 7-Day Canteen Calendar & Finding Quiet Days!
-- Why is generating dates useful? If the canteen had ZERO sales on Saturday
-- & Sunday (Feb 7-8), `GROUP BY order_date` alone would skip those days!
-- With a Recursive Date CTE + LEFT JOIN, every single day appears (even $0 days)!
-- ----------------------------------------------------------------------------
WITH RECURSIVE school_week AS (
    SELECT DATE('2026-02-02') AS cal_date

    UNION ALL

    SELECT DATE_ADD(cal_date, INTERVAL 1 DAY)
    FROM school_week
    WHERE cal_date < '2026-02-09'
)
SELECT
    sw.cal_date,
    DAYNAME(sw.cal_date)                 AS weekday_name,
    COUNT(co.order_id)                   AS orders_count,
    COALESCE(SUM(co.total_amount), 0.00) AS daily_revenue
FROM school_week AS sw
LEFT JOIN canteen_orders AS co
    ON DATE(co.order_date) = sw.cal_date
GROUP BY sw.cal_date, weekday_name
ORDER BY sw.cal_date;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: Climbing the Teacher Mentorship Tree!
-- Remember `teachers.mentor_id`?
-- Liam (6) -> mentored by Priya (3) -> mentored by Eleanor (1).
-- A plain SELF JOIN only shows 1 hop. `WITH RECURSIVE` walks the WHOLE chain!
-- ----------------------------------------------------------------------------
WITH RECURSIVE mentorship_tree AS (
    -- Anchor: top-level senior mentors (mentor_id IS NULL)
    SELECT
        teacher_id,
        CONCAT(first_name, ' ', last_name)             AS teacher_name,
        mentor_id,
        0                                              AS level_depth,
        CAST(CONCAT(first_name, ' ', last_name) AS CHAR(500)) AS mentorship_path
    FROM teachers
    WHERE mentor_id IS NULL

    UNION ALL

    -- Recursive: attach teachers mentored by anyone already in the tree
    SELECT
        t.teacher_id,
        CONCAT(t.first_name, ' ', t.last_name),
        t.mentor_id,
        mt.level_depth + 1,
        CONCAT(mt.mentorship_path, ' -> ', t.first_name, ' ', t.last_name)
    FROM teachers AS t
    INNER JOIN mentorship_tree AS mt
        ON t.mentor_id = mt.teacher_id
)
SELECT
    teacher_id,
    teacher_name,
    level_depth,
    mentorship_path
FROM mentorship_tree
ORDER BY level_depth, teacher_id;

/*
  LINE-BY-LINE EXPLANATION (`WITH RECURSIVE` Hierarchy Traversal):
  - Anchor `SELECT ... WHERE mentor_id IS NULL`:
      Finds the root mentors (Eleanor & Marcus) at `level_depth = 0`.
  - `CAST(... AS CHAR(500))`:
      Sets a wide enough text buffer for `mentorship_path` so longer chains aren't truncated.
  - `UNION ALL` + Recursive `SELECT`:
      Repeatedly joins `teachers` onto rows already discovered in `mentorship_tree`,
      incrementing `level_depth + 1` and appending `-> Teacher Name` until no more mentees exist.
*/
