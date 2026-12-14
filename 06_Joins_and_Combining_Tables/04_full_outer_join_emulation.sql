/*
===============================================================================
  MODULE 06 - LESSON 04: EMULATING FULL OUTER JOIN IN MYSQL
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Some databases (PostgreSQL, SQL Server) have `FULL OUTER JOIN`, which keeps
  unmatched rows from BOTH the Left AND Right tables.
  MySQL does NOT have the `FULL OUTER JOIN` keyword!
  Instead, we easily build it by combining:
    LEFT JOIN   UNION   RIGHT JOIN (with WHERE left_key IS NULL)
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE: Complete Teacher-to-Course Assignment Audit
-- We want to see:
--   1. Matched pairs (Teachers WITH courses)
--   2. Teachers with NO courses (Hannah Kim!)
--   3. Courses with NO teachers (ART-802: 3D Animation Workshop!)
-- All in ONE unified report!
-- ----------------------------------------------------------------------------

-- Part 1: All teachers + any courses they teach (includes Hannah Kim with NULL course)
SELECT
    CONCAT(t.first_name, ' ', t.last_name) AS teacher_name,
    t.department                           AS teacher_dept,
    c.course_code,
    c.course_name
FROM teachers AS t
LEFT JOIN courses AS c
    ON t.teacher_id = c.teacher_id

UNION

-- Part 2: Courses that have NO teacher (includes ART-802 with NULL teacher)
SELECT
    CONCAT(t.first_name, ' ', t.last_name) AS teacher_name,
    t.department                           AS teacher_dept,
    c.course_code,
    c.course_name
FROM teachers AS t
RIGHT JOIN courses AS c
    ON t.teacher_id = c.teacher_id
WHERE t.teacher_id IS NULL;

/*
  LINE-BY-LINE EXPLANATION (`FULL OUTER JOIN` Emulation):
  - First `SELECT` (`LEFT JOIN`)  : Keeps ALL teachers, including Hannah Kim (no course).
  - `UNION`                        : Combines the two result sets vertically.
  - Second `SELECT` (`RIGHT JOIN`) : Fetches courses and keeps ONLY courses with NO teacher
                                     (`WHERE t.teacher_id IS NULL`, i.e., `ART-802`).
*/
