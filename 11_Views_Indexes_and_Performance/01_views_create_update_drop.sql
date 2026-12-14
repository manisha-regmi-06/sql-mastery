/*
===============================================================================
  MODULE 11 - LESSON 01: VIEWS (SAVED VIRTUAL TABLES)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  A `VIEW` is a saved SELECT query that behaves like a table!
  Benefits:
    1. Reusability : save a 4-table JOIN once, then just `SELECT * FROM view_name;`
    2. Security    : give student helpers access to `v_public_teachers` (name +
                     department) WITHOUT exposing `salary`!
  Note: A View does NOT copy data—it always shows LIVE data from underlying tables!
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Security View (Hiding Sensitive Columns Like Teacher Salary!)
-- ----------------------------------------------------------------------------
CREATE OR REPLACE VIEW v_public_teacher_directory AS
SELECT
    teacher_id,
    CONCAT(first_name, ' ', last_name) AS full_name,
    department,
    email
FROM teachers;

-- Query the View just like a normal table!
SELECT *
FROM v_public_teacher_directory
ORDER BY department, full_name;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Reporting View (Wrapping a Multi-Table JOIN!)
-- Make an easy-to-use report card view for teachers!
-- ----------------------------------------------------------------------------
CREATE OR REPLACE VIEW v_student_report_cards AS
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    s.grade_level,
    s.homeroom,
    c.course_code,
    c.course_name,
    e.semester,
    e.score,
    CASE
        WHEN e.score IS NULL THEN 'In Progress'
        WHEN e.score >= 90   THEN 'A'
        WHEN e.score >= 80   THEN 'B'
        WHEN e.score >= 70   THEN 'C'
        WHEN e.score >= 60   THEN 'D'
        ELSE 'F'
    END AS letter_grade
FROM enrollments AS e
INNER JOIN students AS s ON e.student_id = s.student_id
INNER JOIN courses  AS c ON e.course_id  = c.course_id;

-- Now anyone can pull a homeroom's report cards in 3 simple lines!
SELECT student_name, course_code, score, letter_grade
FROM v_student_report_cards
WHERE homeroom = '8A'
  AND semester = 'Spring 2026'
ORDER BY student_name, course_code;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: Checking Existing Views & Dropping One
-- ----------------------------------------------------------------------------
SHOW FULL TABLES WHERE Table_type = 'VIEW';

-- Keep `v_student_report_cards` around or clean up if desired:
-- DROP VIEW IF EXISTS v_public_teacher_directory;
