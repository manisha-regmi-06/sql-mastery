/*
===============================================================================
  MODULE 04 - LESSON 04: DATE AND TIME FUNCTIONS
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Work with birthdays, library due dates, hire dates, and canteen timestamps!
  Key functions:
    CURDATE(), NOW(), YEAR(), MONTH(), DAY(), DAYNAME(),
    DATEDIFF(), TIMESTAMPDIFF(), DATE_ADD(), DATE_SUB(), DATE_FORMAT()
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: What Date/Time Is It Right Now?
-- ----------------------------------------------------------------------------
SELECT
    CURDATE() AS today_date,
    NOW()     AS current_date_and_time;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Extracting Parts of a Date (YEAR, MONTH, DAY, DAYNAME)
-- Let's see which month and day of the week each student was born on!
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    date_of_birth,
    YEAR(date_of_birth)    AS birth_year,
    MONTH(date_of_birth)   AS birth_month,
    DAY(date_of_birth)     AS birth_day,
    DAYNAME(date_of_birth) AS born_on_weekday
FROM students
ORDER BY MONTH(date_of_birth), DAY(date_of_birth);


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: Calculating Exact Ages with TIMESTAMPDIFF()
-- `TIMESTAMPDIFF(UNIT, start_date, end_date)` computes whole units between dates.
-- Never do `YEAR(CURDATE()) - YEAR(dob)`—that's wrong if their birthday hasn't
-- happened yet this year! TIMESTAMPDIFF handles exact birthday math!
-- ----------------------------------------------------------------------------
SELECT
    first_name,
    last_name,
    date_of_birth,
    TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS exact_age_years
FROM students
ORDER BY exact_age_years DESC, date_of_birth ASC;

/*
  EXPLANATION (`TIMESTAMPDIFF` vs Subtracting Years):
  - `TIMESTAMPDIFF(YEAR, start_date, end_date)` counts ONLY *completed* full years.
  - Subtracting `YEAR(CURDATE()) - YEAR(date_of_birth)` would be off by 1 whenever a
    student's birthday has not occurred yet this calendar year.
*/


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: Library Late Days with DATEDIFF() & DATE_ADD()
-- `DATEDIFF(date1, date2)` returns `date1 - date2` in DAYS.
-- Positive = returned AFTER due date (late!).
-- Negative or 0 = returned ON TIME or EARLY!
-- ----------------------------------------------------------------------------
SELECT
    loan_id,
    student_id,
    book_id,
    borrow_date,
    due_date,
    return_date,
    DATEDIFF(return_date, due_date)             AS days_past_due,
    DATE_ADD(due_date, INTERVAL 7 DAY)          AS grace_period_extension
FROM book_loans
WHERE return_date IS NOT NULL;


-- ----------------------------------------------------------------------------
-- EXAMPLE 5: Pretty Date Formatting with DATE_FORMAT()
-- Format codes:
--   %M = Full month name ('February')
--   %b = Short month ('Feb')
--   %d = Day of month ('02')
--   %Y = 4-digit year ('2026')
--   %W = Weekday name ('Monday')
--   %h:%i %p = 12-hour clock with AM/PM
-- ----------------------------------------------------------------------------
SELECT
    order_id,
    order_date,
    DATE_FORMAT(order_date, '%W, %b %d, %Y at %h:%i %p') AS receipt_timestamp
FROM canteen_orders
ORDER BY order_date;
