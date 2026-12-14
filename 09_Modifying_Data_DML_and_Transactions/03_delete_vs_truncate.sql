/*
===============================================================================
  MODULE 09 - LESSON 03: DELETE vs TRUNCATE (REMOVING DATA SAFELY)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  1. `DELETE FROM table WHERE ...` -> removes specific rows (can be rolled back!).
  2. `TRUNCATE TABLE table`        -> wipes ALL rows instantly and resets
                                      AUTO_INCREMENT counter back to 1!
  ALWAYS test your WHERE condition with `SELECT *` BEFORE running `DELETE`!
===============================================================================
*/

USE school_mastery;

-- Set up a practice copy of `canteen_orders` so our real data stays untouched
DROP TABLE IF EXISTS practice_orders;
CREATE TABLE practice_orders LIKE canteen_orders;
INSERT INTO practice_orders SELECT * FROM canteen_orders;


-- ----------------------------------------------------------------------------
-- EXAMPLE 1: DELETE Specific Rows by Primary Key
-- Step 1: Verify what will be deleted!
-- ----------------------------------------------------------------------------
SELECT * FROM practice_orders WHERE order_id = 16;

-- Step 2: Delete that single row
DELETE FROM practice_orders
WHERE order_id = 16;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: DELETE Using a Condition (Needs SQL_SAFE_UPDATES = 0 in Workbench)
-- Delete all practice orders from February 2, 2026.
-- ----------------------------------------------------------------------------
SET SQL_SAFE_UPDATES = 0;

-- Check first:
SELECT * FROM practice_orders
WHERE order_date >= '2026-02-02 00:00:00'
  AND order_date <  '2026-02-03 00:00:00';

-- Now delete:
DELETE FROM practice_orders
WHERE order_date >= '2026-02-02 00:00:00'
  AND order_date <  '2026-02-03 00:00:00';

SET SQL_SAFE_UPDATES = 1;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: DELETE Using JOIN
-- Remove all practice canteen orders belonging to Grade 9 students!
-- ----------------------------------------------------------------------------
SET SQL_SAFE_UPDATES = 0;

DELETE po
FROM practice_orders AS po
INNER JOIN students AS s
    ON po.student_id = s.student_id
WHERE s.grade_level = 9;

SET SQL_SAFE_UPDATES = 1;


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: TRUNCATE TABLE (Fast Full Reset)
-- Empties the ENTIRE table and resets AUTO_INCREMENT to 1.
-- Cannot use WHERE with TRUNCATE!
-- ----------------------------------------------------------------------------
TRUNCATE TABLE practice_orders;

SELECT COUNT(*) AS rows_after_truncate FROM practice_orders;

-- Clean up sandbox table
DROP TABLE IF EXISTS practice_orders;
