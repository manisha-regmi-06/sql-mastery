/*
===============================================================================
  MODULE 12 - LESSON 03: TRIGGERS & AUTOMATIC AUDIT LOGS
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  A `TRIGGER` is code that fires AUTOMATICALLY when a table event occurs
  (`BEFORE` or `AFTER` an `INSERT`, `UPDATE`, or `DELETE`)!
  Inside a trigger:
    - `NEW.column` = the incoming/new value
    - `OLD.column` = the previous value before UPDATE/DELETE
    - `SIGNAL SQLSTATE '45000'` = raise a custom error to BLOCK invalid changes!
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: BEFORE UPDATE Trigger (Guardian Validation!)
-- Prevent anyone from accidentally updating a student's GPA outside 0.00..4.00!
-- ----------------------------------------------------------------------------
DROP TRIGGER IF EXISTS trg_students_validate_gpa;

DELIMITER //

CREATE TRIGGER trg_students_validate_gpa
BEFORE UPDATE ON students
FOR EACH ROW
BEGIN
    IF NEW.gpa IS NOT NULL AND (NEW.gpa < 0.00 OR NEW.gpa > 4.00) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid GPA: Must be between 0.00 and 4.00!';
    END IF;
END //

DELIMITER ;

/*
  LINE-BY-LINE EXPLANATION (`AFTER UPDATE` Audit Trigger):
  - `AFTER UPDATE ON teachers FOR EACH ROW`:
      Fires automatically for every row modified by an `UPDATE` on `teachers`.
  - `IF OLD.salary <> NEW.salary THEN`:
      Only logs an entry when `salary` actually changed (ignores email/dept edits).
  - `OLD` vs `NEW`:
      `OLD.salary` holds the value *before* the UPDATE; `NEW.salary` holds the *new* value.
*/


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: AFTER UPDATE Trigger (Automatic Security Audit Log!)
-- Whenever a teacher's `salary` changes, automatically write a record into
-- `audit_log` showing WHO changed, OLD salary, and NEW salary!
-- ----------------------------------------------------------------------------
DROP TRIGGER IF EXISTS trg_teachers_salary_audit;

DELIMITER //

CREATE TRIGGER trg_teachers_salary_audit
AFTER UPDATE ON teachers
FOR EACH ROW
BEGIN
    IF OLD.salary <> NEW.salary THEN
        INSERT INTO audit_log (table_name, action_type, record_id, details)
        VALUES (
            'teachers',
            'SALARY_UPDATE',
            NEW.teacher_id,
            CONCAT(
                NEW.first_name, ' ', NEW.last_name,
                ' salary changed from $', OLD.salary,
                ' to $', NEW.salary
            )
        );
    END IF;
END //

DELIMITER ;

/*
  LINE-BY-LINE EXPLANATION (`AFTER UPDATE` Audit Trigger):
  - `AFTER UPDATE ON teachers FOR EACH ROW`:
      Fires automatically for every row modified by an `UPDATE` on `teachers`.
  - `IF OLD.salary <> NEW.salary THEN`:
      Only logs an entry when `salary` actually changed (ignores email/dept edits).
  - `OLD` vs `NEW`:
      `OLD.salary` holds the value *before* the UPDATE; `NEW.salary` holds the *new* value.
*/

-- Let's test the audit trigger! Give Hannah Kim (teacher_id = 7) a raise,
-- inspect `audit_log`, and then restore her original salary ($60,000.00)!
UPDATE teachers SET salary = 62500.00 WHERE teacher_id = 7;
UPDATE teachers SET salary = 60000.00 WHERE teacher_id = 7;

SELECT * FROM audit_log ORDER BY log_id DESC;
