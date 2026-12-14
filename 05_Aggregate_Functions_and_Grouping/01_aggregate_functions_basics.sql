/*
===============================================================================
  MODULE 05 - LESSON 01: AGGREGATE FUNCTIONS BASICS
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Summarize an entire column into a SINGLE number:
    - COUNT(*)            -> counts ALL rows (including rows with NULLs)
    - COUNT(column)       -> counts ONLY non-NULL values in that column
    - COUNT(DISTINCT col) -> counts unique non-NULL values
    - SUM(column)         -> adds up all non-NULL numbers
    - AVG(column)         -> calculates the mean (skips NULLs!)
    - MIN(column)         -> smallest number, earliest date, or A-first text
    - MAX(column)         -> largest number, latest date, or Z-last text
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: COUNT(*) vs COUNT(column) vs COUNT(DISTINCT column)
-- Look carefully at the 3 numbers below:
--   - total_students    = 16 (every row in `students`)
--   - students_with_gpa = 15 (Tyler's GPA is NULL, so COUNT(gpa) skips Tyler!)
--   - unique_homerooms  = 6  ('8A','8B','8C','7A','9A','6A')
-- ----------------------------------------------------------------------------
SELECT
    COUNT(*)                  AS total_students,
    COUNT(gpa)                AS students_with_gpa,
    COUNT(nickname)           AS students_with_nickname,
    COUNT(DISTINCT homeroom)  AS unique_homerooms
FROM students;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: SUM, AVG, MIN, MAX on Teacher Salaries
-- Notice we wrap AVG() in ROUND(..., 2) so money looks neat!
-- ----------------------------------------------------------------------------
SELECT
    COUNT(*)              AS total_teachers,
    SUM(salary)           AS total_yearly_payroll,
    ROUND(AVG(salary), 2) AS average_salary,
    MIN(salary)           AS lowest_salary,
    MAX(salary)           AS highest_salary
FROM teachers;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: MIN and MAX Work on Dates and Text Too!
-- ----------------------------------------------------------------------------
SELECT
    MIN(date_of_birth) AS oldest_student_birthday,
    MAX(date_of_birth) AS youngest_student_birthday,
    MIN(last_name)     AS first_alphabetical_lastname,
    MAX(last_name)     AS last_alphabetical_lastname
FROM students;


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: Combining WHERE with Aggregates
-- Calculate the average score ONLY for 'Fall 2025' enrollments.
-- Remember: WHERE filters the rows FIRST, then AVG/MIN/MAX summarize them!
-- ----------------------------------------------------------------------------
SELECT
    COUNT(*)             AS fall_2025_enrollments,
    ROUND(AVG(score), 2) AS avg_fall_score,
    MIN(score)           AS lowest_fall_score,
    MAX(score)           AS highest_fall_score
FROM enrollments
WHERE semester = 'Fall 2025';
