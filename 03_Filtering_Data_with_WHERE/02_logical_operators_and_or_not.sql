/*
===============================================================================
  MODULE 03 - LESSON 02: LOGICAL OPERATORS (AND, OR, NOT)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Combine multiple conditions inside WHERE:
    - AND : BOTH conditions must be TRUE.
    - OR  : AT LEAST ONE condition must be TRUE.
    - NOT : Flips TRUE to FALSE (and FALSE to TRUE).

  IMPORTANT — OPERATOR PRECEDENCE:
  Just as multiplication (*) evaluates before addition (+), `AND` ALWAYS
  evaluates BEFORE `OR`. Always use parentheses `(...)` when mixing `AND`
  and `OR` so your intent is explicit and bug-free.
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Using AND (Narrowing Down Results)
-- Find active students in grade_level 8 with a GPA >= 3.80.
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    grade_level,
    gpa,
    is_active
FROM students
WHERE grade_level = 8
  AND is_active = TRUE
  AND gpa >= 3.80;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Using OR (Widening Results)
-- Find canteen items that are either in the 'Drink' category OR cost <= $2.00.
-- ----------------------------------------------------------------------------
SELECT
    item_name,
    category,
    price
FROM canteen_menu
WHERE category = 'Drink'
   OR price <= 2.00
ORDER BY price ASC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: Using NOT
-- Find library books whose genre is NOT 'Fantasy'.
-- ----------------------------------------------------------------------------
SELECT
    title,
    author,
    genre
FROM library_books
WHERE NOT genre = 'Fantasy';


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: THE CLASSIC BUG — Mixing AND & OR Without Parentheses!
-- Goal: Find students in homeroom '8A' OR '8B' who have a GPA >= 3.70.
--
-- WRONG WAY (no parentheses):
--   WHERE homeroom = '8A' OR homeroom = '8B' AND gpa >= 3.70
-- Because AND runs first, MySQL reads that as:
--   homeroom = '8A'  OR  (homeroom = '8B' AND gpa >= 3.70)
-- That would accidentally let Noah in '8A' (GPA 3.45) slip through!
--
-- RIGHT WAY: Wrap the OR group in parentheses!
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    homeroom,
    gpa
FROM students
WHERE (homeroom = '8A' OR homeroom = '8B')
  AND gpa >= 3.70
ORDER BY homeroom, gpa DESC;

/*
  LINE-BY-LINE EXPLANATION (Why Parentheses Matter):
  - `WHERE (homeroom = '8A' OR homeroom = '8B')`:
      Parentheses force MySQL to evaluate the `OR` condition FIRST—checking whether
      the student belongs to either '8A' or '8B'.
  - `AND gpa >= 3.70`:
      Then requires that same student to ALSO have a GPA of 3.70 or higher.
  - Common Pitfall: Without parentheses, `AND` binds tighter than `OR`, which would
    return ALL '8A' students regardless of GPA!
*/
