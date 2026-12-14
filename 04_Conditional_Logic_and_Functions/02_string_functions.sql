/*
===============================================================================
  MODULE 04 - LESSON 02: STRING (TEXT) FUNCTIONS
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Clean, combine, slice, and format text columns using MySQL string functions.
  Remember: SQL string positions start at 1 (NOT 0 like Python/JavaScript)!
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: CONCAT() and CONCAT_WS() — Gluing Text Together
--   - CONCAT(a, b, c)      -> glues values together. Careful: if ANY input is
--                             NULL, the WHOLE result becomes NULL!
--   - CONCAT_WS(sep, a, b) -> "Concat With Separator": puts `sep` between items
--                             AND automatically skips NULLs!
-- ----------------------------------------------------------------------------
SELECT
    CONCAT(first_name, ' ', last_name)                        AS full_name,
    CONCAT_WS(' - ', first_name, nickname, homeroom)          AS badge_label
FROM students
ORDER BY student_id;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: UPPER() and LOWER() — Changing Case
-- Great for creating standardized usernames or email previews.
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    UPPER(last_name) AS loud_last_name,
    LOWER(CONCAT(first_name, '.', last_name, '@pixelhigh.edu')) AS generated_email
FROM students;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: LENGTH() vs CHAR_LENGTH()
--   - CHAR_LENGTH(str) counts characters (letters/spaces/emojis).
--   - LENGTH(str)      counts BYTES (same for English, larger for emojis/accents).
-- Always prefer CHAR_LENGTH() when checking text length!
-- ----------------------------------------------------------------------------
SELECT
    title,
    CHAR_LENGTH(title) AS title_character_count
FROM library_books
ORDER BY title_character_count DESC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: LEFT(), RIGHT(), and SUBSTRING() — Slicing Text
--   - LEFT(str, n)          -> first n characters
--   - RIGHT(str, n)         -> last n characters
--   - SUBSTRING(str, pos, len) -> starts at position `pos` (1-based!) for `len` chars
-- Let's extract the department prefix and course number from `course_code`!
-- ----------------------------------------------------------------------------
SELECT
    course_code,
    LEFT(course_code, 2)             AS first_two_letters,
    SUBSTRING_INDEX(course_code, '-', 1)  AS dept_prefix,   -- Everything BEFORE '-'
    SUBSTRING_INDEX(course_code, '-', -1) AS course_number  -- Everything AFTER '-'
FROM courses;

/*
  LINE-BY-LINE EXPLANATION (`LEFT` and `SUBSTRING_INDEX`):
  - `LEFT(course_code, 2)`: Extracts the leftmost 2 characters (e.g., `'CS-801'` -> `'CS'`).
  - `SUBSTRING_INDEX(course_code, '-', 1)`:
      Splits at `'-'` and returns everything BEFORE the 1st hyphen (`'MATH-801'` -> `'MATH'`).
  - `SUBSTRING_INDEX(course_code, '-', -1)`:
      Negative count `-1` searches from the RIGHT and returns everything AFTER the last hyphen (`'801'`).
*/


-- ----------------------------------------------------------------------------
-- EXAMPLE 5: TRIM(), REPLACE(), and LPAD()
--   - TRIM('  hello  ')           -> removes extra leading/trailing spaces
--   - REPLACE(str, old, new)      -> swaps text
--   - LPAD(str, total_len, pad)   -> pads the left side (e.g., ID '1' -> '0001')
-- ----------------------------------------------------------------------------
SELECT
    student_id,
    LPAD(student_id, 4, '0')                        AS student_badge_number,
    REPLACE(course_name, 'Intro to', 'Welcome to')  AS friendly_course_title
FROM students
CROSS JOIN (SELECT course_name FROM courses WHERE course_id = 1) AS c
LIMIT 5;
