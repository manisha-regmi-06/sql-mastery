/*
===============================================================================
  MODULE 08 - LESSON 01: OVER() AND PARTITION BY
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Understand how `OVER()` and `PARTITION BY` calculate aggregates WITHOUT
  collapsing rows like `GROUP BY` does!
    - `OVER ()`                  -> window = the ENTIRE query result.
    - `OVER (PARTITION BY col)`  -> window = only rows sharing the same `col`!
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: OVER() — Compare Each Student to the Whole School Average
-- Remember in Module 07 we needed a subquery for this? Look how clean OVER() is!
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    homeroom,
    gpa,
    ROUND(AVG(gpa) OVER (), 2)                   AS school_avg_gpa,
    ROUND(gpa - AVG(gpa) OVER (), 2)             AS diff_from_school_avg
FROM students
WHERE is_active = TRUE
  AND gpa IS NOT NULL
ORDER BY gpa DESC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: OVER (PARTITION BY homeroom) — Compare Within Homeroom!
-- For a student in '8A', `homeroom_avg_gpa` averages ONLY '8A' students!
-- For a student in '8B', `homeroom_avg_gpa` averages ONLY '8B' students!
-- Notice ALL student rows remain visible!
-- ----------------------------------------------------------------------------
SELECT
    homeroom,
    first_name,
    last_name,
    gpa,
    COUNT(*) OVER (PARTITION BY homeroom)                AS homeroom_size,
    ROUND(AVG(gpa) OVER (PARTITION BY homeroom), 2)      AS homeroom_avg_gpa,
    MAX(gpa) OVER (PARTITION BY homeroom)                AS homeroom_top_gpa,
    ROUND(gpa - AVG(gpa) OVER (PARTITION BY homeroom), 2) AS diff_from_homeroom
FROM students
WHERE is_active = TRUE
  AND gpa IS NOT NULL
ORDER BY homeroom ASC, gpa DESC;

/*
  LINE-BY-LINE EXPLANATION (`OVER (PARTITION BY homeroom)`):
  - `COUNT(*) OVER (PARTITION BY homeroom)`:
      Counts students inside each student's OWN homeroom without collapsing rows.
  - `AVG(gpa) OVER (PARTITION BY homeroom)`:
      Computes the homeroom's average GPA and attaches it to every student in that room.
  - `gpa - AVG(gpa) OVER (PARTITION BY homeroom)`:
      Subtracts the homeroom average from the individual student's GPA on the exact same row.
*/


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: Teacher Payroll Share (% of Department Salary Budget)
-- What percentage of their department's salary budget does each teacher earn?
-- ----------------------------------------------------------------------------
SELECT
    department,
    CONCAT(first_name, ' ', last_name) AS teacher_name,
    salary,
    SUM(salary) OVER (PARTITION BY department)                          AS dept_total_salary,
    ROUND((salary / SUM(salary) OVER (PARTITION BY department)) * 100, 1) AS pct_of_dept_budget
FROM teachers
ORDER BY department, salary DESC;
