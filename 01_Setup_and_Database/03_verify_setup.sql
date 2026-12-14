/*
===============================================================================
  MODULE 01 - FILE 03: VERIFY YOUR DATABASE SETUP
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  OVERVIEW:
  Verifies that every table in `school_mastery` was created and populated
  with the expected number of rows.
===============================================================================
*/

USE school_mastery;

-- This query counts the rows in every table and combines them into one neat list.
-- (Don't worry about UNION ALL yet—that is covered in Module 06!)
SELECT 'teachers'       AS table_name, COUNT(*) AS total_rows FROM teachers
UNION ALL
SELECT 'students'       AS table_name, COUNT(*) AS total_rows FROM students
UNION ALL
SELECT 'courses'        AS table_name, COUNT(*) AS total_rows FROM courses
UNION ALL
SELECT 'enrollments'    AS table_name, COUNT(*) AS total_rows FROM enrollments
UNION ALL
SELECT 'school_clubs'   AS table_name, COUNT(*) AS total_rows FROM school_clubs
UNION ALL
SELECT 'club_members'   AS table_name, COUNT(*) AS total_rows FROM club_members
UNION ALL
SELECT 'library_books'  AS table_name, COUNT(*) AS total_rows FROM library_books
UNION ALL
SELECT 'book_loans'     AS table_name, COUNT(*) AS total_rows FROM book_loans
UNION ALL
SELECT 'canteen_menu'   AS table_name, COUNT(*) AS total_rows FROM canteen_menu
UNION ALL
SELECT 'canteen_orders' AS table_name, COUNT(*) AS total_rows FROM canteen_orders
UNION ALL
SELECT 'audit_log'      AS table_name, COUNT(*) AS total_rows FROM audit_log;

-- Expected row counts:
--   teachers:       7
--   students:       16
--   courses:        8
--   enrollments:    40
--   school_clubs:   5
--   club_members:   15
--   library_books:  8
--   book_loans:     8
--   canteen_menu:   8
--   canteen_orders: 16
--   audit_log:      0
