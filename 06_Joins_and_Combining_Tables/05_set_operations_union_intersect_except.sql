/*
===============================================================================
  MODULE 06 - LESSON 05: SET OPERATIONS (UNION, UNION ALL, INTERSECT, EXCEPT)
  Target: MySQL 8.0+ / MySQL Workbench (INTERSECT & EXCEPT added in MySQL 8.0.31+)
===============================================================================
  GOAL:
  JOIN combines tables SIDE-BY-SIDE (more columns).
  Set operations stack query results TOP-TO-BOTTOM (more rows)!

  RULES FOR SET OPERATIONS:
    1. Every SELECT must have the SAME NUMBER of columns.
    2. Columns in the same position must have compatible data types.
    3. Column names come from the FIRST SELECT!

  DIFFERENCE BETWEEN UNION AND UNION ALL:
    - `UNION`     removes duplicate rows (slightly slower because it sorts).
    - `UNION ALL` keeps ALL rows including duplicates (faster!).
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: UNION ALL — School Directory of All People (Teachers + Students)
-- Stack teachers and active students into one single announcement mailing list!
-- ----------------------------------------------------------------------------
SELECT
    'Teacher'                              AS person_role,
    CONCAT(first_name, ' ', last_name)     AS full_name,
    email
FROM teachers

UNION ALL

SELECT
    'Student'                              AS person_role,
    CONCAT(first_name, ' ', last_name)     AS full_name,
    COALESCE(email, 'No Email')            AS email
FROM students
WHERE is_active = TRUE
ORDER BY person_role DESC, full_name ASC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: UNION (Removes Duplicates)
-- Combine students who have a GPA >= 3.85 OR are Club Presidents.
-- If Aarav Patel is BOTH, `UNION` lists Aarav only ONCE!
-- (Try changing UNION to UNION ALL to see Aarav appear twice!)
-- ----------------------------------------------------------------------------
SELECT student_id, first_name, last_name
FROM students
WHERE gpa >= 3.85

UNION

SELECT s.student_id, s.first_name, s.last_name
FROM students AS s
INNER JOIN club_members AS cm ON s.student_id = cm.student_id
WHERE cm.role = 'President'
ORDER BY student_id;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: INTERSECT (MySQL 8.0.31+) — Students Who Are BOTH!
-- Find students who BOTH:
--   1. Have a GPA >= 3.85, AND
--   2. Are a Club President!
-- Note: If you are on an older MySQL (< 8.0.31), use `INNER JOIN` or `IN`!
-- ----------------------------------------------------------------------------
SELECT student_id, first_name, last_name
FROM students
WHERE gpa >= 3.85

INTERSECT

SELECT s.student_id, s.first_name, s.last_name
FROM students AS s
INNER JOIN club_members AS cm ON s.student_id = cm.student_id
WHERE cm.role = 'President';


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: EXCEPT (MySQL 8.0.31+) — In First Query, NOT in Second!
-- Find students with GPA >= 3.85 who are NOT Club Presidents.
-- (In older MySQL < 8.0.31, use `NOT IN` or `LEFT JOIN ... WHERE IS NULL`.)
-- ----------------------------------------------------------------------------
SELECT student_id, first_name, last_name
FROM students
WHERE gpa >= 3.85

EXCEPT

SELECT s.student_id, s.first_name, s.last_name
FROM students AS s
INNER JOIN club_members AS cm ON s.student_id = cm.student_id
WHERE cm.role = 'President';
