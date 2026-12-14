/*
===============================================================================
  MODULE 08 - LESSON 02: RANKING FUNCTIONS (ROW_NUMBER, RANK, DENSE_RANK, NTILE)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Learn the 4 ranking functions and how they treat TIES!
  Suppose Aarav (3.92) and Maya (3.92) tie for 2nd place after Isabella (3.95):
    - `ROW_NUMBER()` -> 1, 2, 3, 4  (never ties; arbitrary tie-breaker)
    - `RANK()`       -> 1, 2, 2, 4  (ties get same rank, SKIPS #3 like Olympics!)
    - `DENSE_RANK()` -> 1, 2, 2, 3  (ties get same rank, NO gap—next is #3!)
    - `NTILE(n)`     -> splits sorted rows into `n` roughly equal buckets!
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Comparing ROW_NUMBER, RANK, and DENSE_RANK Side-by-Side!
-- Watch rows #2 and #3 (Aarav Patel & Maya Lin, both GPA 3.92) and row #4 (Amara 3.85)!
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    grade_level,
    gpa,
    ROW_NUMBER() OVER (ORDER BY gpa DESC, last_name ASC) AS row_num,
    RANK()       OVER (ORDER BY gpa DESC)                AS olympic_rank,
    DENSE_RANK() OVER (ORDER BY gpa DESC)                AS dense_rank_num
FROM students
WHERE is_active = TRUE
  AND gpa IS NOT NULL;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Top 2 Students PER COURSE (CTE + DENSE_RANK Pattern!)
-- You CANNOT put `DENSE_RANK()` directly inside `WHERE`!
-- Why? Because `WHERE` runs BEFORE window functions!
-- Solution: Put the window function inside a CTE, then filter in the outer query!
-- (This is one of the most famous SQL interview patterns in the world!)
-- ----------------------------------------------------------------------------
WITH ranked_scores AS (
    SELECT
        c.course_code,
        c.course_name,
        CONCAT(s.first_name, ' ', s.last_name) AS student_name,
        e.score,
        DENSE_RANK() OVER (
            PARTITION BY c.course_id
            ORDER BY e.score DESC
        ) AS course_rank
    FROM enrollments AS e
    INNER JOIN students AS s ON e.student_id = s.student_id
    INNER JOIN courses  AS c ON e.course_id  = c.course_id
    WHERE e.semester = 'Fall 2025'
      AND e.score IS NOT NULL
)
SELECT
    course_code,
    course_name,
    course_rank,
    student_name,
    score
FROM ranked_scores
WHERE course_rank <= 2
ORDER BY course_code, course_rank;

/*
  LINE-BY-LINE EXPLANATION (Top-N Per Group with CTE + DENSE_RANK):
  - `PARTITION BY c.course_id`: Restarts ranking at #1 inside each course.
  - `ORDER BY e.score DESC`   : Highest score gets `course_rank = 1`.
  - Why wrap in `WITH ranked_scores AS (...)`?
      SQL does not permit window functions inside `WHERE` directly, because `WHERE`
      executes *before* window functions. Placing it in a CTE lets the outer query
      filter `WHERE course_rank <= 2` cleanly.
*/


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: NTILE(4) — Splitting Students Into 4 GPA Quartiles (Tier 1..4)
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    gpa,
    NTILE(4) OVER (ORDER BY gpa DESC) AS gpa_quartile
FROM students
WHERE is_active = TRUE
  AND gpa IS NOT NULL;
