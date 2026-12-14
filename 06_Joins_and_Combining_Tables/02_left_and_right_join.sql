/*
===============================================================================
  MODULE 06 - LESSON 02: LEFT JOIN, RIGHT JOIN & FINDING UNMATCHED ROWS
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  `INNER JOIN` drops rows that don't have a match.
  `LEFT JOIN` keeps ALL rows from the LEFT table—even if they have NO match
  in the RIGHT table!
  SUPERPOWER PATTERN: `LEFT JOIN ... WHERE right_table.id IS NULL` finds
  "who has NOT done X yet?" (e.g., students not in any club!).
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: LEFT JOIN — Show ALL Courses (Even Unassigned Ones!)
-- Course 8 ('3D Animation Workshop') has no teacher yet, so with LEFT JOIN
-- it STILL appears with `teacher_name = 'TBD'`!
-- ----------------------------------------------------------------------------
SELECT
    c.course_code,
    c.course_name,
    COALESCE(CONCAT(t.first_name, ' ', t.last_name), 'TBD (Unassigned)') AS teacher_name
FROM courses AS c
LEFT JOIN teachers AS t
    ON c.teacher_id = t.teacher_id
ORDER BY c.course_code;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: THE ANTI-JOIN PATTERN (`LEFT JOIN ... WHERE IS NULL`)
-- Find active students who have NOT joined ANY school club yet!
-- How it works:
--   1. LEFT JOIN keeps every student.
--   2. Students with no club get NULL in `cm.club_id`.
--   3. `WHERE cm.club_id IS NULL` filters down to ONLY those students!
-- ----------------------------------------------------------------------------
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    s.grade_level,
    s.homeroom
FROM students AS s
LEFT JOIN club_members AS cm
    ON s.student_id = cm.student_id
WHERE cm.club_id IS NULL
  AND s.is_active = TRUE
ORDER BY s.grade_level, s.last_name;

/*
  LINE-BY-LINE EXPLANATION (Anti-Join Pattern):
  - `FROM students AS s LEFT JOIN club_members AS cm`:
      Keeps ALL students—even those with zero rows in `club_members`.
  - `WHERE cm.club_id IS NULL`:
      Unmatched students receive `NULL` in every `cm.*` column; filtering for `IS NULL`
      isolates ONLY the students who belong to zero clubs.
  - `AND s.is_active = TRUE`:
      Excludes inactive/transferred students from the result.
*/


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: LEFT JOIN + COUNT(right_col) — Be Careful Not to Use COUNT(*)!
-- Show EVERY student and how many canteen orders they placed.
-- CRITICAL LESSON:
--   - `COUNT(co.order_id)` counts 0 for students with no orders (because NULL
--     is skipped by COUNT(column)!).
--   - `COUNT(*)` would wrongly say `1` for students with no orders!
-- ----------------------------------------------------------------------------
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    COUNT(co.order_id)                     AS total_orders,
    COALESCE(SUM(co.total_amount), 0.00)   AS total_spent
FROM students AS s
LEFT JOIN canteen_orders AS co
    ON s.student_id = co.student_id
GROUP BY s.student_id, student_name
ORDER BY total_spent DESC, student_name ASC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: RIGHT JOIN — Keep ALL Rows From the RIGHT Table
-- Show ALL teachers, even teachers who aren't assigned to any course yet
-- (look for Hannah Kim!).
-- (Tip: Most developers prefer rewriting RIGHT JOIN as a LEFT JOIN by
--  swapping the tables, because reading left-to-right is easier!)
-- ----------------------------------------------------------------------------
SELECT
    CONCAT(t.first_name, ' ', t.last_name) AS teacher_name,
    t.department,
    c.course_code,
    c.course_name
FROM courses AS c
RIGHT JOIN teachers AS t
    ON c.teacher_id = t.teacher_id
ORDER BY t.teacher_id;
