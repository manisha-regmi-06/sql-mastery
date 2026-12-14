/*
===============================================================================
  MODULE 12 - LESSON 01: STORED PROCEDURES
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Package multi-step SQL logic into a named procedure you can run anytime
  with `CALL procedure_name(...)`!
  Parameter modes:
    - `IN`    : value passed INTO the procedure (default)
    - `OUT`   : value sent BACK OUT by the procedure
    - `INOUT` : passed in, modified, and returned
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Simple Procedure With an `IN` Parameter
-- Look up any student's report card just by passing their `student_id`!
-- ----------------------------------------------------------------------------
DROP PROCEDURE IF EXISTS sp_get_student_report_card;

DELIMITER //

CREATE PROCEDURE sp_get_student_report_card(IN p_student_id INT)
BEGIN
    SELECT
        CONCAT(s.first_name, ' ', s.last_name) AS student_name,
        s.homeroom,
        c.course_code,
        c.course_name,
        e.semester,
        e.score
    FROM enrollments AS e
    INNER JOIN students AS s ON e.student_id = s.student_id
    INNER JOIN courses  AS c ON e.course_id  = c.course_id
    WHERE s.student_id = p_student_id
    ORDER BY e.semester, c.course_code;
END //

DELIMITER ;

/*
  LINE-BY-LINE EXPLANATION (`sp_buy_canteen_snack`):
  - `DELIMITER // ... DELIMITER ;`:
      Prevents MySQL Workbench from splitting the procedure at inner semicolons.
  - `IN` vs `OUT` parameters:
      `p_student_id`, `p_item_id`, `p_quantity` are inputs; `p_status_msg` sends a
      result string back out into `@receipt`.
  - `DECLARE v_price ...` + `SELECT ... INTO v_price`:
      Stores query results in local variables inside the procedure.
  - `IF / ELSEIF / ELSE`:
      Validates invalid IDs, non-positive quantities, and insufficient balance BEFORE
      touching any money.
  - `START TRANSACTION ... COMMIT`:
      Ensures deducting balance and inserting the order happen atomically together.
*/

-- Run the procedure for Aarav (student_id = 1) and Maya (student_id = 2)!
CALL sp_get_student_report_card(1);
CALL sp_get_student_report_card(2);


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Procedure With `IN` + `OUT` Parameters and `IF / ELSE`
-- Buy a canteen snack safely: checks if the student has enough balance!
-- (Uses ROLLBACK at the end of our test call or a safe check so you can test!)
-- ----------------------------------------------------------------------------
DROP PROCEDURE IF EXISTS sp_buy_canteen_snack;

DELIMITER //

CREATE PROCEDURE sp_buy_canteen_snack(
    IN  p_student_id INT,
    IN  p_item_id    INT,
    IN  p_quantity   INT,
    OUT p_status_msg VARCHAR(150)
)
BEGIN
    DECLARE v_price   DECIMAL(6, 2);
    DECLARE v_balance DECIMAL(8, 2);
    DECLARE v_total   DECIMAL(8, 2);

    -- Look up item price and student's current canteen balance
    SELECT price INTO v_price FROM canteen_menu WHERE item_id = p_item_id;
    SELECT canteen_balance INTO v_balance FROM students WHERE student_id = p_student_id;

    SET v_total = v_price * p_quantity;

    IF v_price IS NULL OR v_balance IS NULL THEN
        SET p_status_msg = 'Error: Invalid student or menu item ID.';
    ELSEIF p_quantity <= 0 THEN
        SET p_status_msg = 'Error: Quantity must be at least 1.';
    ELSEIF v_balance < v_total THEN
        SET p_status_msg = CONCAT('Declined: Need $', v_total, ', balance is only $', v_balance);
    ELSE
        -- Deduct balance & record order atomically!
        START TRANSACTION;
            UPDATE students
            SET canteen_balance = canteen_balance - v_total
            WHERE student_id = p_student_id;

            INSERT INTO canteen_orders (student_id, item_id, quantity, order_date, total_amount)
            VALUES (p_student_id, p_item_id, p_quantity, NOW(), v_total);
        COMMIT;

        SET p_status_msg = CONCAT('Approved! Charged $', v_total, '. Remaining: $', v_balance - v_total);
    END IF;
END //

DELIMITER ;

/*
  LINE-BY-LINE EXPLANATION (`sp_buy_canteen_snack`):
  - `DELIMITER // ... DELIMITER ;`:
      Prevents MySQL Workbench from splitting the procedure at inner semicolons.
  - `IN` vs `OUT` parameters:
      `p_student_id`, `p_item_id`, `p_quantity` are inputs; `p_status_msg` sends a
      result string back out into `@receipt`.
  - `DECLARE v_price ...` + `SELECT ... INTO v_price`:
      Stores query results in local variables inside the procedure.
  - `IF / ELSEIF / ELSE`:
      Validates invalid IDs, non-positive quantities, and insufficient balance BEFORE
      touching any money.
  - `START TRANSACTION ... COMMIT`:
      Ensures deducting balance and inserting the order happen atomically together.
*/

-- Let's test trying to buy 50 pizzas for Oliver (student_id = 9, balance $5.00)!
CALL sp_buy_canteen_snack(9, 1, 50, @receipt);
SELECT @receipt AS canteen_register_output;
