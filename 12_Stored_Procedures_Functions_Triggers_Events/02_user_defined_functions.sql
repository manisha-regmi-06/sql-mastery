/*
===============================================================================
  MODULE 12 - LESSON 02: USER-DEFINED FUNCTIONS (UDFs)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  DIFFERENCE BETWEEN A PROCEDURE AND A FUNCTION:
    - Stored Procedure : called via `CALL my_proc(...)`, can return result sets,
                         cannot be used inside a `SELECT` expression.
    - Stored Function  : returns ONE single value, and CAN be called right
                         inside `SELECT`, `WHERE`, and `ORDER BY`!

  MYSQL NOTE:
  Include `DETERMINISTIC` (same input always gives same output) and `NO SQL`
  when your function only does math/logic, so MySQL allows creation cleanly!
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Create `fn_letter_grade(score)`
-- Remember writing that 7-line `CASE WHEN` for letter grades in Module 04?
-- Turn it into a neat reusable function once, and use it everywhere!
-- ----------------------------------------------------------------------------
DROP FUNCTION IF EXISTS fn_letter_grade;

DELIMITER //

CREATE FUNCTION fn_letter_grade(p_score DECIMAL(5, 2))
RETURNS VARCHAR(15)
DETERMINISTIC
NO SQL
BEGIN
    IF p_score IS NULL THEN
        RETURN 'In Progress';
    ELSEIF p_score >= 90 THEN
        RETURN 'A';
    ELSEIF p_score >= 80 THEN
        RETURN 'B';
    ELSEIF p_score >= 70 THEN
        RETURN 'C';
    ELSEIF p_score >= 60 THEN
        RETURN 'D';
    ELSE
        RETURN 'F';
    END IF;
END //

DELIMITER ;

-- Look how clean our SELECT query becomes using `fn_letter_grade()`!
SELECT
    s.first_name,
    s.last_name,
    c.course_code,
    e.semester,
    e.score,
    fn_letter_grade(e.score) AS letter_grade
FROM enrollments AS e
INNER JOIN students AS s ON e.student_id = s.student_id
INNER JOIN courses  AS c ON e.course_id  = c.course_id
WHERE e.semester = 'Spring 2026'
ORDER BY e.score DESC;


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Create `fn_library_late_fee(due_date, return_date)`
-- Calculates $0.25 per day late, or $0.00 if returned on time!
-- ----------------------------------------------------------------------------
DROP FUNCTION IF EXISTS fn_library_late_fee;

DELIMITER //

CREATE FUNCTION fn_library_late_fee(p_due DATE, p_returned DATE)
RETURNS DECIMAL(6, 2)
DETERMINISTIC
NO SQL
BEGIN
    DECLARE v_days_late INT;
    SET v_days_late = DATEDIFF(COALESCE(p_returned, CURDATE()), p_due);

    IF v_days_late > 0 THEN
        RETURN v_days_late * 0.25;
    ELSE
        RETURN 0.00;
    END IF;
END //

DELIMITER ;

-- Test our late fee function on `book_loans`!
SELECT
    loan_id,
    student_id,
    due_date,
    return_date,
    fn_library_late_fee(due_date, return_date) AS late_fee_owed
FROM book_loans
ORDER BY late_fee_owed DESC;
