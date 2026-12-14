/*
===============================================================================
  MODULE 04 - LESSON 03: NUMERIC AND MATH FUNCTIONS
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Do clean calculations for grades, canteen prices, and averages using:
    ROUND, CEIL, FLOOR, TRUNCATE, ABS, MOD, POW, SQRT, RAND
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: ROUND(), CEIL(), FLOOR(), and TRUNCATE()
-- Suppose a test score average or GPA needs rounding:
--   - ROUND(num, decimals) -> normal rounding (5 rounds up)
--   - CEIL(num)            -> always rounds UP to next whole integer (ceiling)
--   - FLOOR(num)           -> always rounds DOWN to whole integer (floor)
--   - TRUNCATE(num, dec)   -> chops off extra decimals WITHOUT rounding
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    gpa,
    ROUND(gpa, 1)    AS rounded_1_decimal,
    CEIL(gpa)        AS rounded_up,
    FLOOR(gpa)       AS rounded_down,
    TRUNCATE(gpa, 1) AS chopped_1_decimal
FROM students
WHERE gpa IS NOT NULL;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: ABS() (Absolute Value — Distance Without Negative Signs)
-- How far is each student's GPA from a 3.50 Honor Roll target?
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    gpa,
    gpa - 3.50            AS signed_difference,
    ABS(gpa - 3.50)       AS distance_from_honor_roll
FROM students
WHERE gpa IS NOT NULL
ORDER BY distance_from_honor_roll ASC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: MOD() (Modulo / Remainder After Division) — Odd vs Even IDs
-- `MOD(student_id, 2)` (or `student_id % 2`) returns 0 for even IDs and 1 for
-- odd IDs—useful for splitting records evenly into two groups.
-- ----------------------------------------------------------------------------
SELECT
    student_id,
    first_name,
    last_name,
    CASE
        WHEN MOD(student_id, 2) = 0 THEN 'Team Even'
        ELSE 'Team Odd'
    END AS science_fair_team
FROM students
WHERE grade_level = 8;


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: POW() and SQRT() + Random Picker with RAND()
-- Need to pick 2 random students to hand out worksheets today?
-- ORDER BY RAND() LIMIT 2 shuffles rows randomly!
-- ----------------------------------------------------------------------------
SELECT
    POW(2, 5)  AS two_to_the_fifth,
    SQRT(144)  AS square_root_of_144;

SELECT
    first_name,
    last_name,
    homeroom
FROM students
WHERE is_active = TRUE
ORDER BY RAND()
LIMIT 2;
