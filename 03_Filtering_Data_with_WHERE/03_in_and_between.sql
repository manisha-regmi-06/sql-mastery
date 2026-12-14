/*
===============================================================================
  MODULE 03 - LESSON 03: SHORTCUT OPERATORS (IN AND BETWEEN)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Write cleaner, shorter WHERE clauses instead of repeating `OR` or `AND`:
    - `IN (a, b, c)`          checks if a value matches ANY item in a list.
    - `BETWEEN low AND high`  checks if a value is inside a range (INCLUSIVE!).
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Using IN Instead of Multiple ORs
-- Find courses in Computer Science, Mathematics, or Science.
-- Much cleaner than: WHERE department = 'Computer Science' OR department = ...
-- ----------------------------------------------------------------------------
SELECT
    course_code,
    course_name,
    department
FROM courses
WHERE department IN ('Computer Science', 'Mathematics', 'Science')
ORDER BY department, course_code;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Using NOT IN to Exclude a List
-- Find canteen items that are NOT Main dishes and NOT Desserts.
-- Warning: Never put NULL inside a NOT IN (...) list—if NULL is inside the
-- list, NOT IN returns 0 rows! (We'll explain why in Lesson 05.)
-- ----------------------------------------------------------------------------
SELECT
    item_name,
    category,
    price
FROM canteen_menu
WHERE category NOT IN ('Main', 'Dessert');


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: Using BETWEEN for Numbers (Inclusive!)
-- Find students with a GPA between 3.40 and 3.80.
-- IMPORTANT: BETWEEN 3.40 AND 3.80 INCLUDES both 3.40 and 3.80!
-- It is identical to: gpa >= 3.40 AND gpa <= 3.80.
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    gpa
FROM students
WHERE gpa BETWEEN 3.40 AND 3.80
ORDER BY gpa DESC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: Using BETWEEN for Dates
-- Find all enrollments during August 2025.
-- ----------------------------------------------------------------------------
SELECT
    enrollment_id,
    student_id,
    course_id,
    enrolled_date
FROM enrollments
WHERE enrolled_date BETWEEN '2025-08-01' AND '2025-08-31'
ORDER BY enrolled_date;


-- ----------------------------------------------------------------------------
-- EXAMPLE 5: NOT BETWEEN
-- Find books published outside the 2000-2015 window (either older or newer).
-- ----------------------------------------------------------------------------
SELECT
    title,
    published_year
FROM library_books
WHERE published_year NOT BETWEEN 2000 AND 2015
ORDER BY published_year;
