/*
===============================================================================
  MODULE 05 - LESSON 03: HAVING vs WHERE (+ CONDITIONAL AGGREGATION)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Know the exact difference between `WHERE` and `HAVING`:
    - `WHERE`  filters INDIVIDUAL ROWS *before* GROUP BY runs.
               (Cannot use COUNT, AVG, SUM inside WHERE!)
    - `HAVING` filters WHOLE GROUPS *after* GROUP BY runs.
               (CAN use COUNT, AVG, SUM inside HAVING!)
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Filtering Groups with HAVING
-- Find homerooms that have AT LEAST 3 active students AND an average GPA >= 3.40.
-- Step 1 (WHERE):  keep only active students.
-- Step 2 (GROUP):  put them into `homeroom` buckets.
-- Step 3 (HAVING): keep only buckets with COUNT(*) >= 3 AND AVG(gpa) >= 3.40.
-- ----------------------------------------------------------------------------
SELECT
    homeroom,
    COUNT(*)           AS active_students,
    ROUND(AVG(gpa), 2) AS avg_gpa
FROM students
WHERE is_active = TRUE
GROUP BY homeroom
HAVING COUNT(*) >= 3
   AND AVG(gpa) >= 3.40
ORDER BY avg_gpa DESC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Finding High-Earning Canteen Menu Items
-- Which item_ids brought in more than $8.00 in total sales?
-- ----------------------------------------------------------------------------
SELECT
    item_id,
    SUM(quantity)     AS units_sold,
    SUM(total_amount) AS total_revenue
FROM canteen_orders
GROUP BY item_id
HAVING SUM(total_amount) > 8.00
ORDER BY total_revenue DESC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: Conditional Aggregation (A Pro Teacher Trick!)
-- Combine `SUM(CASE WHEN ... THEN 1 ELSE 0 END)` to count multiple categories
-- side-by-side in ONE query!
-- Let's count how many A's, B's, and C-or-lower grades each semester has!
-- ----------------------------------------------------------------------------
SELECT
    semester,
    COUNT(*)                                                   AS total_enrollments,
    SUM(CASE WHEN score >= 90 THEN 1 ELSE 0 END)               AS a_grades,
    SUM(CASE WHEN score >= 80 AND score < 90 THEN 1 ELSE 0 END) AS b_grades,
    SUM(CASE WHEN score < 80 THEN 1 ELSE 0 END)                AS c_or_below,
    SUM(CASE WHEN score IS NULL THEN 1 ELSE 0 END)             AS ungraded
FROM enrollments
GROUP BY semester;

/*
  LINE-BY-LINE EXPLANATION (Conditional Aggregation):
  - `CASE WHEN score >= 90 THEN 1 ELSE 0 END`:
      Turns each row into `1` if the condition is true, or `0` if false.
  - `SUM(...)`:
      Adds up all the `1`s inside each `semester` group—effectively counting multiple
      sub-categories side-by-side in a single scan of the table!
*/
