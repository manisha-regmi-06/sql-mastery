/*
===============================================================================
  MODULE 04 - LESSON 01: CASE WHEN EXPRESSIONS (CONDITIONAL LOGIC)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Use `CASE` to add conditional labels or categories inside a query
  (equivalent to `if / else if / else` in programming languages):
    CASE
        WHEN condition1 THEN result1
        WHEN condition2 THEN result2
        ELSE fallback_result
    END

  NOTE:
  MySQL evaluates `WHEN` branches from top to bottom and stops at the first
  match. Always place your strictest or highest-priority conditions first.
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Searched CASE — Converting Numeric Scores to Letter Grades
-- Notice how we handle NULL first (otherwise NULL falls into ELSE!).
-- ----------------------------------------------------------------------------
SELECT
    enrollment_id,
    student_id,
    course_id,
    semester,
    score,
    CASE
        WHEN score IS NULL THEN 'In Progress'
        WHEN score >= 90   THEN 'A'
        WHEN score >= 80   THEN 'B'
        WHEN score >= 70   THEN 'C'
        WHEN score >= 60   THEN 'D'
        ELSE 'F'
    END AS letter_grade
FROM enrollments
ORDER BY semester, score DESC;

/*
  LINE-BY-LINE EXPLANATION (`CASE WHEN`):
  - `WHEN score IS NULL THEN 'In Progress'`:
      Checked FIRST so missing scores don't accidentally fall through to `ELSE 'F'`.
  - `WHEN score >= 90 THEN 'A'` down to `>= 60`:
      MySQL evaluates branches top-to-bottom and exits on the FIRST match.
      So `94.5` matches `>= 90` ('A') and stops—it will never also evaluate `>= 80`.
  - `ELSE 'F' END AS letter_grade`:
      Catches any remaining numeric score below 60, closes with `END`, and aliases the column.
*/


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Student Academic Standing Badges
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    gpa,
    CASE
        WHEN gpa IS NULL THEN 'New Transfer'
        WHEN gpa >= 3.85 THEN 'Principal''s Gold List'
        WHEN gpa >= 3.50 THEN 'Honor Roll'
        WHEN gpa >= 3.00 THEN 'Good Standing'
        ELSE 'Needs Study Support'
    END AS academic_tier
FROM students
WHERE is_active = TRUE
ORDER BY gpa DESC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: Simple CASE (Matching One Column to Exact Values)
-- When you only check equality (=) on one column, you can put the column
-- right after CASE!
-- ----------------------------------------------------------------------------
SELECT
    item_name,
    category,
    CASE category
        WHEN 'Main'    THEN 'Hot Lunch Entree'
        WHEN 'Snack'   THEN 'Quick Break Bite'
        WHEN 'Drink'   THEN 'Beverage'
        WHEN 'Dessert' THEN 'Sweet Treat'
        ELSE 'Other'
    END AS menu_section
FROM canteen_menu;


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: Using CASE Inside ORDER BY (Custom Sort Order!)
-- Suppose we want '8A', '8B', '8C' students to show up BEFORE other grades,
-- regardless of alphabetical order!
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    grade_level,
    homeroom
FROM students
ORDER BY
    CASE
        WHEN grade_level = 8 THEN 1
        WHEN grade_level = 7 THEN 2
        WHEN grade_level = 9 THEN 3
        ELSE 4
    END ASC,
    homeroom ASC,
    last_name ASC;
