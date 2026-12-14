/*
===============================================================================
  MODULE 13 - FILE 03: MYSQL WORKBENCH QUICK REFERENCE CHEAT SHEET
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  Pin or bookmark this file! Every essential pattern in one tidy place.
===============================================================================
*/

USE school_mastery;

-- 1. QUERY EXECUTION ORDER (Write top-to-bottom; MySQL runs in numbered order!)
--    5: SELECT   DISTINCT col1, COUNT(*) AS cnt
--    1: FROM     table1 AS t1
--    1: JOIN     table2 AS t2 ON t1.id = t2.t1_id
--    2: WHERE    t1.col2 = 'value' AND t1.col3 IS NOT NULL
--    3: GROUP BY col1
--    4: HAVING   COUNT(*) >= 2
--    6: ORDER BY cnt DESC
--    7: LIMIT    10 OFFSET 0;

-- 2. NULL HANDLING CHEAT SHEET
--    col IS NULL                   -- Check missing
--    col IS NOT NULL               -- Check present
--    COALESCE(col, 'Fallback')     -- First non-NULL value
--    NULLIF(divisor, 0)            -- Returns NULL if divisor = 0 (prevents /0 crash!)

-- 3. CONDITIONAL LOGIC
--    CASE WHEN cond THEN val ELSE other END
--    IF(cond, true_val, false_val)

-- 4. JOINS QUICK GUIDE
--    INNER JOIN  -> Matches in BOTH tables
--    LEFT JOIN   -> ALL from left + matching right (NULL if no match)
--    Anti-Join   -> LEFT JOIN right_tbl ON ... WHERE right_tbl.id IS NULL
--    SELF JOIN   -> Join table to itself with two aliases (e.g., t JOIN t AS m)
--    FULL OUTER  -> LEFT JOIN ... UNION RIGHT JOIN ... WHERE left.id IS NULL

-- 5. WINDOW FUNCTIONS TEMPLATE
--    DENSE_RANK() OVER (PARTITION BY group_col ORDER BY sort_col DESC)
--    LAG(col, 1)  OVER (PARTITION BY group_col ORDER BY time_col ASC)
--    SUM(col)     OVER (ORDER BY time_col ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)

-- 6. MYSQL WORKBENCH PRO SHORTCUTS & TIPS
--    * Ctrl+Shift+Enter (Cmd+Shift+Enter on Mac) : Run statement under cursor
--    * Ctrl+Enter                                : Run statement under cursor (in newer builds)
--    * SET SQL_SAFE_UPDATES = 0; ... = 1;        : Temporarily allow bulk UPDATE/DELETE
--    * DELIMITER // ... END // DELIMITER ;       : Required for Procedures, Functions, Triggers
--    * EXPLAIN / EXPLAIN ANALYZE SELECT ...      : Inspect indexes & execution plan

SELECT 'You have completed SQL Mastery! Keep building awesome databases!' AS graduation_message;
