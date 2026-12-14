/*
===============================================================================
  MODULE 09 - LESSON 04: TRANSACTIONS (START TRANSACTION, COMMIT, ROLLBACK)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  SCENARIO:
  Suppose Aarav transfers $10.00 of canteen balance to Noah.
  That requires TWO SQL updates:
    Step 1: Subtract $10.00 from Aarav.
    Step 2: Add $10.00 to Noah.
  If an error occurs right after Step 1, Aarav loses $10 and Noah never
  receives it—leaving the database in an inconsistent state!
  A TRANSACTION bundles both steps into ONE atomic ("all-or-nothing") unit:
    - `START TRANSACTION;` -> begin atomic unit of work
    - `COMMIT;`            -> save ALL changes permanently
    - `ROLLBACK;`          -> undo everything back to START TRANSACTION
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Practicing ROLLBACK (The Ultimate Undo Button!)
-- Run these statements one by one in MySQL Workbench to watch it in action!
-- ----------------------------------------------------------------------------
SELECT student_id, first_name, canteen_balance
FROM students
WHERE student_id IN (1, 3);

START TRANSACTION;

    -- Step 1: Take $10 from Aarav (student_id = 1)
    UPDATE students
    SET canteen_balance = canteen_balance - 10.00
    WHERE student_id = 1;

    -- Step 2: Give $10 to Noah (student_id = 3)
    UPDATE students
    SET canteen_balance = canteen_balance + 10.00
    WHERE student_id = 3;

    -- Peek inside the transaction (YOU see the temporary new balances!)
    SELECT student_id, first_name, canteen_balance
    FROM students
    WHERE student_id IN (1, 3);

-- Oops! Let's pretend Aarav changed his mind -> UNDO EVERYTHING!
ROLLBACK;

-- Verify: Both balances are 100% back to original ($34.50 and $12.75)!
SELECT student_id, first_name, canteen_balance
FROM students
WHERE student_id IN (1, 3);

/*
  EXPLANATION (How `START TRANSACTION` / `ROLLBACK` / `COMMIT` Work):
  - `START TRANSACTION;` : Opens an isolated atomic unit of work (autocommit paused).
  - `UPDATE ...`         : Changes are visible only to your session until committed.
  - `ROLLBACK;`          : Reverts ALL changes made since `START TRANSACTION;`.
  - Use `COMMIT;` instead of `ROLLBACK;` when you want changes saved permanently.
*/


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: SAVEPOINT (Partial Undo Checkpoints Like a Video Game!)
-- ----------------------------------------------------------------------------
START TRANSACTION;

    UPDATE students
    SET canteen_balance = canteen_balance + 5.00
    WHERE student_id = 1;

    SAVEPOINT after_aarav_bonus;  -- Checkpoint!

    UPDATE students
    SET canteen_balance = canteen_balance + 500.00  -- Oops, typo! Meant $5, not $500!
    WHERE student_id = 3;

    -- Rewind ONLY back to our checkpoint (keeps Aarav's $5, undoes Noah's $500)
    ROLLBACK TO SAVEPOINT after_aarav_bonus;

    -- Rollback the whole demo so our master data stays unchanged!
ROLLBACK;
