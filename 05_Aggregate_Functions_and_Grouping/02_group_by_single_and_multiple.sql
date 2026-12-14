/*
===============================================================================
  MODULE 05 - LESSON 02: GROUPING DATA WITH GROUP BY
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Instead of one summary for the WHOLE table, put rows into "buckets"
  using `GROUP BY` and summarize EACH bucket!

  THE GOLDEN RULE OF GROUP BY (MySQL ONLY_FULL_GROUP_BY):
  Every column in your `SELECT` list MUST either:
    1. Be listed in your `GROUP BY` clause, OR
    2. Be wrapped inside an aggregate function like COUNT(), AVG(), SUM(), etc.!
  If you violate this rule, MySQL 8.0 throws Error 1055!
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Students Per Homeroom (Single-Column GROUP BY)
-- Think of sorting students into buckets labeled '6A', '7A', '8A', '8B', etc.,
-- then counting how many students are in each bucket and averaging their GPA!
-- ----------------------------------------------------------------------------
SELECT
    homeroom,
    COUNT(*)             AS student_count,
    ROUND(AVG(gpa), 2)   AS avg_gpa,
    MAX(gpa)             AS top_gpa
FROM students
WHERE is_active = TRUE
GROUP BY homeroom
ORDER BY homeroom ASC;

/*
  LINE-BY-LINE EXPLANATION (`WHERE` + `GROUP BY` + `ORDER BY`):
  - `FROM students`        : Starts with all 16 student rows.
  - `WHERE is_active = TRUE`: Filters out inactive students BEFORE grouping.
  - `GROUP BY homeroom`    : Places remaining students into one bucket per `homeroom`.
  - `COUNT(*) / AVG / MAX` : Summarizes each bucket independently into one row per homeroom.
  - `ORDER BY homeroom ASC`: Sorts the final summary rows alphabetically.
*/


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Books Per Genre in the Library
-- Notice we sum `copies_available` (total physical books) vs COUNT(*) (titles).
-- ----------------------------------------------------------------------------
SELECT
    genre,
    COUNT(*)              AS distinct_titles,
    SUM(copies_available) AS total_physical_copies
FROM library_books
GROUP BY genre
ORDER BY total_physical_copies DESC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: Multi-Column GROUP BY (Sub-Buckets!)
-- Group enrollments by BOTH `semester` AND `course_id`.
-- Each unique (semester, course_id) pair gets its own summary row!
-- ----------------------------------------------------------------------------
SELECT
    semester,
    course_id,
    COUNT(score)         AS graded_students,
    ROUND(AVG(score), 2) AS avg_score
FROM enrollments
GROUP BY semester, course_id
ORDER BY semester ASC, course_id ASC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: Grouping by a Calculated Value (Birth Year!)
-- You can group by an expression or function, like YEAR(date_of_birth).
-- ----------------------------------------------------------------------------
SELECT
    YEAR(date_of_birth) AS birth_year,
    COUNT(*)            AS number_of_students
FROM students
GROUP BY YEAR(date_of_birth)
ORDER BY birth_year ASC;
