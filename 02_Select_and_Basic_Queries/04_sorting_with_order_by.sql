/*
===============================================================================
  MODULE 02 - LESSON 04: SORTING RESULTS WITH ORDER BY
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Tables don't guarantee any display order unless you ask for one!
  Use `ORDER BY` at the bottom of your query to sort alphabetically,
  numerically, or by date:
    - ASC  = Ascending  (A -> Z, 1 -> 100, oldest -> newest) [DEFAULT]
    - DESC = Descending (Z -> A, 100 -> 1, newest -> oldest)
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Alphabetical Sort (ASC is default, but writing it is super clear)
-- Sort students alphabetically by last name (A to Z).
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    homeroom
FROM students
ORDER BY last_name ASC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Highest to Lowest (DESC)
-- Who has the highest GPA in the school?
-- Note: In MySQL ASC puts NULLs first, DESC puts NULLs last!
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    grade_level,
    gpa
FROM students
ORDER BY gpa DESC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: Multi-Column Sorting (Tie-Breaker Rule!)
-- Sort first by `homeroom` A -> Z.
-- If two students are in the SAME homeroom (a tie!), sort them by `gpa` DESC.
-- If they STILL tie in GPA, sort by `last_name` ASC!
-- ----------------------------------------------------------------------------
SELECT
    homeroom,
    first_name,
    last_name,
    gpa
FROM students
ORDER BY
    homeroom ASC,
    gpa DESC,
    last_name ASC;

/*
  LINE-BY-LINE EXPLANATION (Multi-Column Tie-Breaker Sorting):
  - `homeroom ASC`  : Primary sort—groups all '6A', '7A', '8A', '8B' rows together A->Z.
  - `gpa DESC`      : First tie-breaker—within the SAME homeroom, highest GPA comes first.
  - `last_name ASC` : Second tie-breaker—if two students in the same homeroom have
                      the exact same GPA (e.g. 3.92), sort them alphabetically by last_name.
*/


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: Sorting by an Alias or Calculated Expression
-- Remember Lesson 02? You CAN sort by a column alias you created in SELECT!
-- Let's list canteen items from most calories per dollar to least.
-- ----------------------------------------------------------------------------
SELECT
    item_name,
    price,
    calories,
    calories / price AS calories_per_dollar
FROM canteen_menu
ORDER BY calories_per_dollar DESC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 5: Sorting Dates
-- List library loans from newest borrow_date to oldest.
-- ----------------------------------------------------------------------------
SELECT
    loan_id,
    book_id,
    student_id,
    borrow_date,
    return_date
FROM book_loans
ORDER BY borrow_date DESC;
