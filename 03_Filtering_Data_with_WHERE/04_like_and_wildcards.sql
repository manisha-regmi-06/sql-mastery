/*
===============================================================================
  MODULE 03 - LESSON 04: TEXT PATTERN MATCHING (LIKE & WILDCARDS)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  What if you only remember part of a student's name or a book's title?
  Use `LIKE` with two special wildcard characters:
    %  (percent sign)  = matches ZERO, ONE, or MANY characters of any kind
    _  (underscore)    = matches EXACTLY ONE single character

  MYSQL NOTE:
  In MySQL with our default collation (utf8mb4_unicode_ci), `LIKE` is
  case-insensitive! So 'a%' matches both 'Aarav' and 'aarav'.
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Starts With ('A%')
-- Find all students whose first name starts with the letter 'A'.
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    homeroom
FROM students
WHERE first_name LIKE 'A%';


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Ends With ('%ez')
-- Find students whose last name ends with 'ez'.
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name
FROM students
WHERE last_name LIKE '%ez';


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: Contains Anywhere ('%Pizza%' or '%SQL%')
-- Find any library book that has the word 'SQL' or 'Python' in its title.
-- ----------------------------------------------------------------------------
SELECT
    title,
    author,
    genre
FROM library_books
WHERE title LIKE '%SQL%'
   OR title LIKE '%Python%';


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: Exact Length Using Underscore (_)
-- Find students whose first name is EXACTLY 4 letters long (4 underscores).
-- Matches 'Maya', 'Noah', 'Liam', etc. Does NOT match 'Zoe' (3) or 'Aarav' (5).
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name
FROM students
WHERE first_name LIKE '____';


-- ----------------------------------------------------------------------------
-- EXAMPLE 5: Combining _ and %
-- Find students whose first name has 'a' as the SECOND letter!
-- '_' = 1st letter (anything), 'a' = 2nd letter, '%' = everything after.
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name
FROM students
WHERE first_name LIKE '_a%';


-- ----------------------------------------------------------------------------
-- EXAMPLE 6: Searching for a Literal '%' or '_' with ESCAPE
-- Suppose you wanted to search for an email containing an underscore '_'
-- (e.g., 'test_user@...')—if you write '%_%', MySQL treats '_' as "any char"!
-- Tell MySQL which escape character to use (like '\') so '\_' means literal '_'.
-- Let's test finding course codes that have a literal hyphen '-' followed by '80':
-- (Hyphen isn't a wildcard, so this shows how ESCAPE works cleanly too!)
-- ----------------------------------------------------------------------------
SELECT
    course_code,
    course_name
FROM courses
WHERE course_code LIKE '%\_%' ESCAPE '\\'; -- Finds 0 rows here because codes use '-', not '_'!
