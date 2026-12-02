-- ============================================================================
-- FILE: 10_case_expressions.sql
-- MODULE: 01_SQL_Basics_and_Filtering
-- TOPIC: Conditional Logic in SQL (CASE WHEN ... THEN ... ELSE ... END)
-- ============================================================================

USE sql_mastery_db;


-- 1. Searched CASE Expression (Evaluating conditions/ranges — like IF / ELSE IF)
SELECT 
    first_name,
    last_name,
    salary,
    CASE 
        WHEN salary >= 110000 THEN 'Executive Band'     -- Checked 1st: stops as soon as a condition is TRUE
        WHEN salary >= 80000  THEN 'Senior Band'        -- Checked 2nd: catches 80,000 to 109,999
        ELSE 'Standard Band'                            -- Fallback if none of the above matched
    END AS Compensation_Tier                            -- Every CASE block must close with END
FROM employees
ORDER BY salary DESC;
/*
  WHAT THIS QUERY IS ABOUT:
  Categorizes every employee into a salary band ('Executive', 'Senior', or 'Standard')
  based on their salary.

  WHY IT IS USED:
  CASE brings IF/THEN/ELSE decision-making directly into SQL queries, letting you
  group continuous numbers into clean labels or buckets without modifying the table.
*/


-- 2. Simple CASE Expression (Matching exact values of one column)
SELECT 
    order_id,
    status,
    CASE status                                         -- Compares 'status' against each WHEN value
        WHEN 'Delivered' THEN 'Completed'
        WHEN 'Shipped'   THEN 'In Transit'
        WHEN 'Pending'   THEN 'Awaiting Dispatch'
        ELSE 'Closed / Cancelled'
    END AS Customer_Friendly_Status
FROM orders;
/*
  WHAT THIS QUERY IS ABOUT:
  Translates internal database order statuses into customer-facing descriptions.

  WHY IT IS USED:
  When checking exact equality on a single column, Simple CASE (`CASE column WHEN val`)
  is cleaner and more compact than repeating `WHEN status = ...` on every line.
*/


-- 3. Using CASE to handle NULL values cleanly in calculations
SELECT 
    first_name,
    last_name,
    salary,
    bonus_pct,
    CASE 
        WHEN bonus_pct IS NULL THEN 0
        ELSE ROUND(salary * (bonus_pct / 100), 2)
    END AS Estimated_Bonus_USD
FROM employees;
/*
  WHAT THIS QUERY IS ABOUT:
  Calculates each employee's dollar bonus, returning 0 instead of NULL when bonus_pct is missing.

  WHY IT IS USED:
  In SQL, any math involving NULL (`76000 * NULL`) produces NULL. CASE lets you catch
  NULLs safely and substitute a clean default value.
*/