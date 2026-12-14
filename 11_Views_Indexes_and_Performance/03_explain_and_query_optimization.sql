/*
===============================================================================
  MODULE 11 - LESSON 03: EXPLAIN & QUERY OPTIMIZATION
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Use `EXPLAIN` (and `EXPLAIN ANALYZE` in MySQL 8.0.18+) to inspect MySQL's
  execution plan BEFORE your query slows down production!

  WHAT TO LOOK FOR IN `EXPLAIN` OUTPUT (`type` column, best to worst):
    1. `const` / `eq_ref` : Instant lookup via Primary/Unique Key (AWESOME!)
    2. `ref` / `range`    : Index lookup / range scan (GREAT!)
    3. `index`            : Scans the whole index tree (OK)
    4. `ALL`              : FULL TABLE SCAN — reads every single row! (SLOW on huge tables!)
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Compare `type = const` (Indexed PK) vs `type = ALL` (No Index)
-- Look at the `type` and `possible_keys` columns in the Workbench result grid!
-- ----------------------------------------------------------------------------
EXPLAIN
SELECT * FROM students WHERE student_id = 1;      -- type = const (instant!)

EXPLAIN
SELECT * FROM students WHERE last_name = 'Patel'; -- type = ALL (full scan—no index on last_name)


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: EXPLAIN ANALYZE (MySQL 8.0.18+) — Actual Timings & Row Counts!
-- ----------------------------------------------------------------------------
EXPLAIN ANALYZE
SELECT
    s.first_name,
    s.last_name,
    c.course_code,
    e.score
FROM enrollments AS e
INNER JOIN students AS s ON e.student_id = s.student_id
INNER JOIN courses  AS c ON e.course_id  = c.course_id
WHERE e.semester = 'Spring 2026';


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: INDEX-KILLING TRAP #1 — Wrapping an Indexed Column in a Function!
-- Suppose `enrolled_date` or `date_of_birth` has an index:
--   BAD  (kills index!): WHERE YEAR(enrolled_date) = 2025
--   GOOD (uses index!):  WHERE enrolled_date >= '2025-01-01' AND enrolled_date < '2026-01-01'
-- Keeping the column "bare" on the left side lets MySQL use B-Tree range scans!
-- ----------------------------------------------------------------------------
SELECT enrollment_id, student_id, enrolled_date
FROM enrollments
WHERE enrolled_date >= '2025-01-01'
  AND enrolled_date <  '2026-01-01';


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: INDEX-KILLING TRAP #2 — Leading Wildcard in LIKE
--   - `LIKE 'Pat%'`  -> CAN use an index (starts with 'Pat')!
--   - `LIKE '%tel'`  -> CANNOT use a standard B-Tree index (leading '%').
--   - Also avoid `SELECT *` in production apps—only fetch columns you need!
-- ----------------------------------------------------------------------------
SELECT student_id, first_name, last_name
FROM students
WHERE last_name LIKE 'Pat%';
