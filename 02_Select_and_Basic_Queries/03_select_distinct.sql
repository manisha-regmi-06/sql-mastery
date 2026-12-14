/*
===============================================================================
  MODULE 02 - LESSON 03: REMOVING DUPLICATES WITH SELECT DISTINCT
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Columns often contain repeating values (such as multiple students sharing
  the same homeroom or grade level).
  `SELECT DISTINCT` returns each unique value only once.
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Without DISTINCT vs With DISTINCT
-- First, let's see what `homeroom` looks like without DISTINCT (16 rows, lots
-- of repeats like '8A', '8A', '8A'...).
-- ----------------------------------------------------------------------------
SELECT homeroom
FROM students;

-- Now add DISTINCT right after SELECT.
-- Output shrinks to ONLY the unique homeroom names!
SELECT DISTINCT homeroom
FROM students;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Unique Grade Levels at Pixel High School
-- ----------------------------------------------------------------------------
SELECT DISTINCT grade_level
FROM students;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: DISTINCT Across Multiple Columns
-- What happens when you put TWO columns after DISTINCT?
-- MySQL keeps unique COMBINATIONS (pairs) of (department, teacher_id).
-- Notice Mathematics appears once per teacher, or if two courses share the same
-- (department, teacher_id) like MATH-801 and MATH-701 (both taught by teacher 2),
-- that duplicate pair is collapsed into ONE row!
-- ----------------------------------------------------------------------------
SELECT DISTINCT
    department,
    teacher_id
FROM courses;


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: How DISTINCT Treats NULL
-- If multiple rows have NULL in a column, DISTINCT groups all NULLs together
-- and shows NULL only ONCE in the result.
-- ----------------------------------------------------------------------------
SELECT DISTINCT nickname
FROM students;
