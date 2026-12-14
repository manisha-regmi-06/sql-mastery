/*
===============================================================================
  MODULE 09 - LESSON 01: INSERTING DATA (INSERT INTO & UPSERT)
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  Add new rows into a table safely!
  To keep our main `students` and `canteen_menu` tables clean for later lessons,
  we'll create a temporary practice sandbox table `practice_menu` first!
===============================================================================
*/

USE school_mastery;

-- Create a practice copy of `canteen_menu` (structure + data)
DROP TABLE IF EXISTS practice_menu;
CREATE TABLE practice_menu LIKE canteen_menu;
INSERT INTO practice_menu SELECT * FROM canteen_menu;


-- ----------------------------------------------------------------------------
-- EXAMPLE 1: Single-Row INSERT (Always Name Your Columns!)
-- Why list column names explicitly?
--   1. `item_id` is AUTO_INCREMENT, so MySQL fills it in automatically!
--   2. If someone adds a new column later, your query won't unexpectedly break.
-- ----------------------------------------------------------------------------
INSERT INTO practice_menu (item_name, category, price, calories, is_vegetarian)
VALUES ('Blueberry Muffin', 'Dessert', 2.25, 290, TRUE);


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: Multi-Row INSERT (Much Faster Than 3 Separate INSERTs!)
-- ----------------------------------------------------------------------------
INSERT INTO practice_menu (item_name, category, price, calories, is_vegetarian)
VALUES
    ('Turkey Sandwich', 'Main',  4.25, 350, FALSE),
    ('Apple Juice Box', 'Drink', 1.25, 110, TRUE),
    ('Trail Mix Pack',  'Snack', 1.75, 220, TRUE);


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: INSERT IGNORE (Skip Errors on Duplicate UNIQUE Keys)
-- `item_name` has a UNIQUE constraint. Trying to insert 'Cheese Pizza Slice'
-- normally crashes with Error 1062 (Duplicate entry). `INSERT IGNORE` turns that
-- crash into a harmless warning and keeps inserting any other valid rows!
-- ----------------------------------------------------------------------------
INSERT IGNORE INTO practice_menu (item_name, category, price, calories, is_vegetarian)
VALUES
    ('Cheese Pizza Slice', 'Main', 3.50, 320, TRUE),  -- Duplicate! Skipped silently
    ('Sparkling Water',    'Drink', 1.50, 0, TRUE);   -- New! Inserted!


-- ----------------------------------------------------------------------------
-- EXAMPLE 4: ON DUPLICATE KEY UPDATE ("UPSERT" = Insert OR Update!)
-- If 'Blueberry Muffin' doesn't exist yet -> INSERT it.
-- If it ALREADY exists (UNIQUE key collision!) -> UPDATE its price instead!
-- Note: MySQL 8.0.20+ recommends giving the new row an alias (`AS new_item`)
-- instead of the older `VALUES(price)` syntax.
-- ----------------------------------------------------------------------------
INSERT INTO practice_menu (item_name, category, price, calories, is_vegetarian)
VALUES ('Blueberry Muffin', 'Dessert', 2.50, 290, TRUE) AS new_item
ON DUPLICATE KEY UPDATE
    price = new_item.price;

/*
  EXPLANATION (`ON DUPLICATE KEY UPDATE` / Upsert):
  - MySQL first attempts to `INSERT` the row.
  - Because `'Blueberry Muffin'` already exists on the `UNIQUE` column `item_name`,
    instead of throwing Error 1062, MySQL runs the `UPDATE` branch and sets `price`
    to `new_item.price` (`2.50`).
*/

-- Let's inspect our practice_menu!
SELECT * FROM practice_menu ORDER BY item_id;

-- Clean up sandbox table when done
DROP TABLE IF EXISTS practice_menu;
