/*
===============================================================================
  MODULE 04 - LESSON 05: TYPE CASTING & NULL HELPER FUNCTIONS
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  1. Convert data from one type to another (`CAST`, `CONVERT`).
  2. Master all 4 conditional/NULL helpers in MySQL:
     `IF(cond, yes, no)`, `IFNULL(a, b)`, `COALESCE(...)`, `NULLIF(a, b)`.
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: CAST() — Converting Between Types
-- Sometimes you want a decimal treated as a signed integer, or a number as text,
-- or a datetime converted to just a DATE (chopping off the time).
-- ----------------------------------------------------------------------------
SELECT
    order_id,
    order_date,
    CAST(order_date AS DATE)    AS order_day_only,
    total_amount,
    CAST(total_amount AS SIGNED) AS whole_dollars_rounded
FROM canteen_orders
LIMIT 8;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: MySQL's Quick IF(condition, value_if_true, value_if_false)
-- Simpler than a full CASE WHEN when you only have 2 outcomes (Yes/No).
-- ----------------------------------------------------------------------------
SELECT
    item_name,
    price,
    is_vegetarian,
    IF(is_vegetarian = TRUE, 'Vegetarian Friendly', 'Contains Meat') AS diet_label,
    IF(price < 3.00, 'Budget Pick', 'Standard')                      AS price_tag
FROM canteen_menu;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: COALESCE() Chaining Multiple Fallbacks
-- Pick the student's nickname; if NULL, use their first_name!
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    nickname,
    COALESCE(nickname, first_name) AS preferred_name
FROM students;


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: NULLIF(a, b) — Preventing "Divide By Zero" Errors!
-- `NULLIF(a, b)` returns NULL if `a = b`, otherwise it returns `a`.
-- Why is that awesome? In SQL, dividing by 0 causes an error (or NULL in MySQL).
-- Using `value / NULLIF(divisor, 0)` safely turns `0` into `NULL` so your
-- query never crashes!
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    canteen_balance,
    NULLIF(canteen_balance, 0.00)              AS safe_balance_or_null,
    ROUND(100.00 / NULLIF(canteen_balance, 0), 2) AS ratio_without_zero_crash
FROM students
WHERE student_id IN (1, 16);

/*
  EXPLANATION (`NULLIF` Division-by-Zero Guard):
  - `NULLIF(canteen_balance, 0)` compares `canteen_balance` to `0`:
      * If `canteen_balance = 0` (Emma, ID 16), it returns `NULL`.
      * Otherwise, it returns `canteen_balance` unchanged.
  - Dividing `100.00 / NULL` safely yields `NULL` instead of a division-by-zero error.
*/
