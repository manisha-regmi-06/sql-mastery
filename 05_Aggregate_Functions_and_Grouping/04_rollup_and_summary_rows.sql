/*
===============================================================================
  MODULE 05 - LESSON 04: WITH ROLLUP & GROUP_CONCAT()
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Two awesome MySQL reporting superpowers:
    1. `GROUP BY ... WITH ROLLUP` -> automatically adds subtotals & a Grand Total row!
    2. `GROUP_CONCAT()`           -> combines values from a group into one comma list!
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Automatic Subtotals & Grand Total with WITH ROLLUP
-- Notice the final row where `grade_level` is NULL—that's the Grand Total!
-- Tip: We use `COALESCE(CAST(grade_level AS CHAR), 'ALL GRADES')` or GROUPING()
-- so the Grand Total row has a clean label instead of NULL!
-- ----------------------------------------------------------------------------
SELECT
    IF(GROUPING(grade_level) = 1, 'ALL GRADES', CAST(grade_level AS CHAR)) AS grade_bucket,
    COUNT(*)             AS student_count,
    ROUND(AVG(gpa), 2)   AS avg_gpa,
    SUM(canteen_balance) AS total_canteen_money
FROM students
WHERE is_active = TRUE
GROUP BY grade_level WITH ROLLUP;

/*
  LINE-BY-LINE EXPLANATION (`WITH ROLLUP` & `GROUPING()`):
  - `GROUP BY grade_level WITH ROLLUP`:
      Produces one row per `grade_level`, PLUS one extra super-aggregate Grand Total row at the bottom.
  - `GROUPING(grade_level) = 1`:
      Returns `1` ONLY on the synthetic Grand Total row created by `WITH ROLLUP` (and `0` on
      normal group rows)—allowing `IF(...)` to label it `'ALL GRADES'` cleanly instead of `NULL`.
*/


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Multi-Level Rollup (Subtotals Per Category + Grand Total)
-- ----------------------------------------------------------------------------
SELECT
    IF(GROUPING(category) = 1, 'GRAND TOTAL', category) AS category,
    COUNT(*)           AS menu_items,
    ROUND(AVG(price), 2) AS avg_price,
    SUM(calories)      AS combined_calories
FROM canteen_menu
GROUP BY category WITH ROLLUP;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: GROUP_CONCAT() — Building Comma-Separated Class Rosters!
-- Show each homeroom alongside a single readable list of its students' first names.
-- We can even sort names inside GROUP_CONCAT using ORDER BY!
-- ----------------------------------------------------------------------------
SELECT
    homeroom,
    COUNT(*) AS student_count,
    GROUP_CONCAT(first_name ORDER BY first_name ASC SEPARATOR ', ') AS student_roster
FROM students
WHERE is_active = TRUE
GROUP BY homeroom
ORDER BY homeroom;
