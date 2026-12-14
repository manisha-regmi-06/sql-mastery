/*
===============================================================================
  MODULE 03 - LESSON 05: THE MYSTERY OF NULL (IS NULL / IS NOT NULL)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Understand what `NULL` really means in SQL!
  - `NULL` is NOT zero (0).
  - `NULL` is NOT an empty string ('').
  - `NULL` means "UNKNOWN / MISSING / NOT ENTERED YET".

  THE #1 BEGINNER MISTAKE IN SQL:
  Writing `WHERE nickname = NULL` -> THIS ALWAYS RETURNS ZERO ROWS!
  Why? Because "unknown equals unknown" is NOT true—it's unknown!
  You MUST ask `WHERE nickname IS NULL` or `WHERE nickname IS NOT NULL`.
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: The Wrong Way vs The Right Way
-- Try running this first: it returns 0 rows even though Noah & Chloe have NULL!
-- ----------------------------------------------------------------------------
SELECT first_name, last_name, nickname
FROM students
WHERE nickname = NULL;  -- BUG! Never use `= NULL`!

-- Now run the CORRECT way using `IS NULL`:
SELECT
    first_name,
    last_name,
    nickname
FROM students
WHERE nickname IS NULL;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Finding Unreturned Library Books (Real-World Use of IS NULL!)
-- In `book_loans`, `return_date` is NULL while the student still has the book.
-- ----------------------------------------------------------------------------
SELECT
    loan_id,
    book_id,
    student_id,
    borrow_date,
    due_date,
    return_date
FROM book_loans
WHERE return_date IS NULL;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: Finding Rows That DO Have Values (IS NOT NULL)
-- List students who DO have a school email address on file.
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    email
FROM students
WHERE email IS NOT NULL
ORDER BY last_name;


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: Replacing NULL for Display with IFNULL() and COALESCE()
-- What if we want to print '(No Nickname)' instead of ugly NULL on a report?
--   - `IFNULL(col, fallback)`   -> MySQL shortcut for 2 arguments
--   - `COALESCE(a, b, c, ...)` -> Standard SQL! Returns the FIRST non-NULL item
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    IFNULL(nickname, '(No Nickname)')       AS display_nickname,
    COALESCE(email, 'Email Pending Setup')  AS contact_email
FROM students
ORDER BY student_id;

/*
  EXPLANATION (IFNULL vs COALESCE):
  - `IFNULL(nickname, '(No Nickname)')`:
      MySQL-specific function taking 2 arguments: returns `nickname` if present,
      otherwise returns `'(No Nickname)'`.
  - `COALESCE(email, 'Email Pending Setup')`:
      ANSI standard SQL function that accepts 2 OR MORE arguments and returns the
      first non-NULL value in the list (prefer `COALESCE` for portability).
*/
