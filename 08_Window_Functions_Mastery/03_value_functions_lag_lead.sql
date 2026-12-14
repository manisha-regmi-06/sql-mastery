/*
===============================================================================
  MODULE 08 - LESSON 03: VALUE FUNCTIONS (LAG, LEAD, FIRST_VALUE, LAST_VALUE)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Look BACKWARD or FORWARD across rows without a self-join!
    - `LAG(col, 1)`  -> grabs value from the PREVIOUS row in the window.
    - `LEAD(col, 1)` -> grabs value from the NEXT row in the window.
    - `FIRST_VALUE(col)` / `LAST_VALUE(col)` -> grabs first/last in the window.
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Tracking Student Improvement from Fall 2025 -> Spring 2026!
-- Partition by (student_id, course_id) and order by `enrolled_date` so
-- Fall 2025 comes first and Spring 2026 comes second!
-- `LAG(e.score)` on the Spring 2026 row grabs their Fall 2025 score!
-- ----------------------------------------------------------------------------
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_code,
    e.semester,
    e.score                                AS current_score,
    LAG(e.score) OVER (
        PARTITION BY e.student_id, e.course_id
        ORDER BY e.enrolled_date ASC
    )                                      AS previous_semester_score,
    e.score - LAG(e.score) OVER (
        PARTITION BY e.student_id, e.course_id
        ORDER BY e.enrolled_date ASC
    )                                      AS score_improvement
FROM enrollments AS e
INNER JOIN students AS s ON e.student_id = s.student_id
INNER JOIN courses  AS c ON e.course_id  = c.course_id
WHERE c.course_code = 'CS-801'
ORDER BY student_name, e.enrolled_date;

/*
  LINE-BY-LINE EXPLANATION (`LAG()` Semester Comparison):
  - `PARTITION BY e.student_id, e.course_id`:
      Groups rows so each student's CS-801 history is its own isolated timeline.
  - `ORDER BY e.enrolled_date ASC`:
      Puts 'Fall 2025' first and 'Spring 2026' second.
  - `LAG(e.score) OVER (...)`:
      On the 'Fall 2025' row, there is no prior row so `LAG` returns `NULL`.
      On the 'Spring 2026' row, `LAG` reaches back one row to grab the 'Fall 2025' score!
*/


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: LEAD() — Days Until a Student's Next Canteen Purchase!
-- ----------------------------------------------------------------------------
SELECT
    student_id,
    order_id,
    order_date,
    total_amount,
    LEAD(order_date) OVER (
        PARTITION BY student_id
        ORDER BY order_date ASC
    ) AS next_order_date,
    DATEDIFF(
        LEAD(order_date) OVER (PARTITION BY student_id ORDER BY order_date ASC),
        order_date
    ) AS days_until_next_visit
FROM canteen_orders
WHERE student_id IN (1, 2, 5, 8)
ORDER BY student_id, order_date;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: FIRST_VALUE() and LAST_VALUE()
-- IMPORTANT WINDOW FRAME NOTE FOR `LAST_VALUE()`:
-- By default, `ORDER BY` sets the window frame to `RANGE BETWEEN UNBOUNDED
-- PRECEDING AND CURRENT ROW`—meaning `LAST_VALUE` only sees up to the current
-- row! To see the TRUE last row of the whole partition, add:
--   `ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING`!
-- ----------------------------------------------------------------------------
SELECT
    department,
    CONCAT(first_name, ' ', last_name) AS teacher_name,
    salary,
    FIRST_VALUE(CONCAT(first_name, ' ', last_name)) OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS highest_paid_in_dept,
    LAST_VALUE(CONCAT(first_name, ' ', last_name)) OVER (
        PARTITION BY department
        ORDER BY salary DESC
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS lowest_paid_in_dept
FROM teachers
ORDER BY department, salary DESC;
