/*
===============================================================================
  MODULE 08 - LESSON 04: RUNNING TOTALS & WINDOW FRAMES (ROWS BETWEEN)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Build cumulative (running) totals and moving averages using window frames!
  Common frame clauses:
    - `ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW` -> Running Total!
    - `ROWS BETWEEN 2 PRECEDING AND CURRENT ROW`         -> 3-Row Moving Avg!
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Running Total of Daily Canteen Revenue!
-- Step 1 (CTE): sum sales for each day.
-- Step 2: compute cumulative revenue day by day!
-- ----------------------------------------------------------------------------
WITH daily_sales AS (
    SELECT
        DATE(order_date)  AS sale_day,
        COUNT(*)          AS orders_count,
        SUM(total_amount) AS daily_revenue
    FROM canteen_orders
    GROUP BY DATE(order_date)
)
SELECT
    sale_day,
    orders_count,
    daily_revenue,
    SUM(daily_revenue) OVER (
        ORDER BY sale_day ASC
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_revenue,
    ROUND(AVG(daily_revenue) OVER (
        ORDER BY sale_day ASC
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ), 2) AS moving_3_day_avg
FROM daily_sales
ORDER BY sale_day ASC;

/*
  LINE-BY-LINE EXPLANATION (Cumulative Sum & Moving Average):
  - `WITH daily_sales AS (...)`: First aggregates raw orders into one total per day.
  - `ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW`:
      Includes every day from Day 1 up to the current day—producing a running total.
  - `ROWS BETWEEN 2 PRECEDING AND CURRENT ROW`:
      Creates a sliding 3-day window (2 previous days + current day) for a moving average.
*/


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Cumulative Canteen Spending Per Student (Running Balance Tracker)
-- Watch each student's total spending climb order by order!
-- ----------------------------------------------------------------------------
SELECT
    s.first_name,
    co.order_id,
    co.order_date,
    co.total_amount,
    SUM(co.total_amount) OVER (
        PARTITION BY co.student_id
        ORDER BY co.order_date ASC, co.order_id ASC
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_student_spent
FROM canteen_orders AS co
INNER JOIN students AS s ON co.student_id = s.student_id
ORDER BY s.first_name, co.order_date, co.order_id;
