/*
===============================================================================
  MODULE 09 - LESSON 02: UPDATING DATA SAFELY (UPDATE & SQL_SAFE_UPDATES)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  BEST PRACTICE FOR UPDATE:
  NEVER run `UPDATE table SET ...` without validating your `WHERE` clause in a
  `SELECT` first! Omitting `WHERE` overwrites EVERY row in the table.

  WORKBENCH SAFE UPDATES NOTE:
  MySQL Workbench blocks `UPDATE` if your `WHERE` doesn't use a KEY column
  (Error 1175). We show BOTH:
    1. Filtering by Primary Key (works with Safe Updates ON), AND
    2. Temporarily disabling `SQL_SAFE_UPDATES = 0` when updating by category.
===============================================================================
*/

USE school_mastery;

-- Create a practice copy of `students` and `canteen_menu`
DROP TABLE IF EXISTS practice_students;
CREATE TABLE practice_students LIKE students;
INSERT INTO practice_students SELECT * FROM students;


-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Safe Update by Primary Key (Works Even With Safe Updates ON!)
-- Step 1: Preview the row with SELECT first!
-- ----------------------------------------------------------------------------
SELECT student_id, first_name, last_name, nickname, canteen_balance
FROM practice_students
WHERE student_id = 3;

-- Step 2: Update Noah's nickname and add $10.00 to his canteen balance.
UPDATE practice_students
SET
    nickname        = 'Noey',
    canteen_balance = canteen_balance + 10.00
WHERE student_id = 3;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Bulk Update by Non-Key Column (Using SQL_SAFE_UPDATES Toggle)
-- Add a $5.00 canteen bonus to every active student in grade_level 8.
-- Notice `grade_level` is NOT a key, so Workbench requires SQL_SAFE_UPDATES = 0.
-- ----------------------------------------------------------------------------
SET SQL_SAFE_UPDATES = 0;

UPDATE practice_students
SET canteen_balance = canteen_balance + 5.00
WHERE grade_level = 8
  AND is_active = TRUE;

SET SQL_SAFE_UPDATES = 1;  -- Always turn safety shield back ON!


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: UPDATE with JOIN (Multi-Table Update!)
-- Suppose we want to give a +0.05 GPA bonus to every student who is a
-- 'President' of any school club!
-- ----------------------------------------------------------------------------
SET SQL_SAFE_UPDATES = 0;

UPDATE practice_students AS ps
INNER JOIN club_members AS cm
    ON ps.student_id = cm.student_id
SET ps.gpa = LEAST(4.00, ps.gpa + 0.05)  -- LEAST caps GPA at 4.00 max!
WHERE cm.role = 'President'
  AND ps.gpa IS NOT NULL;

SET SQL_SAFE_UPDATES = 1;

/*
  LINE-BY-LINE EXPLANATION (`UPDATE` with `JOIN`):
  - `UPDATE practice_students AS ps INNER JOIN club_members AS cm ...`:
      Matches each student to their club roles so we can filter by `cm.role`.
  - `SET ps.gpa = LEAST(4.00, ps.gpa + 0.05)`:
      Adds 0.05 to GPA, while `LEAST(4.00, ...)` prevents anyone's GPA from exceeding 4.00.
  - `SET SQL_SAFE_UPDATES = 0 / 1`:
      Temporarily disables Workbench's Safe Updates guard for this non-PK filter,
      then immediately re-enables protection afterward.
*/

-- Verify the updates!
SELECT student_id, first_name, last_name, nickname, gpa, canteen_balance
FROM practice_students
ORDER BY student_id;

-- Clean up
DROP TABLE IF EXISTS practice_students;
