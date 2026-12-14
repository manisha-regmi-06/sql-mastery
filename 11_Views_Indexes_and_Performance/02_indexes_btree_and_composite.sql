/*
===============================================================================
  MODULE 11 - LESSON 02: INDEXES (SINGLE-COLUMN & COMPOSITE)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Understand how B-Tree Indexes speed up `WHERE`, `JOIN`, and `ORDER BY`!
  - PRIMARY KEY and UNIQUE columns ALREADY get automatic indexes in MySQL.
  - FOREIGN KEY columns in InnoDB ALSO get indexes automatically.
  - We add extra indexes on columns we frequently filter or sort by!

  TRADE-OFF (Nothing is Free!):
  Indexes make `SELECT` much faster, but make `INSERT/UPDATE/DELETE` slightly
  slower (because MySQL also has to update the index book). Don't index every
  single column blindly!
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Inspect Existing Indexes on `students`
-- Notice PRIMARY and `email` (UNIQUE) already have B-Tree indexes!
-- ----------------------------------------------------------------------------
SHOW INDEX FROM students;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Creating a Composite Index (Multi-Column Index)
-- Suppose the school app constantly searches students by `(grade_level, homeroom)`.
-- LEFTMOST PREFIX RULE:
--   An index on `(grade_level, homeroom)` speeds up queries filtering on:
--     1. `grade_level` alone, OR
--     2. `grade_level` AND `homeroom` together!
--   It does NOT help a query filtering ONLY on `homeroom` (just like a phone
--   book sorted by `(LastName, FirstName)` helps find "Patel, Aarav" or "Patel",
--   but NOT everyone whose first name is "Aarav"!).
-- ----------------------------------------------------------------------------
CREATE INDEX idx_students_grade_homeroom
    ON students (grade_level, homeroom);

SHOW INDEX FROM students;

-- Clean up the demo index (or keep it—either is fine!)
DROP INDEX idx_students_grade_homeroom ON students;
