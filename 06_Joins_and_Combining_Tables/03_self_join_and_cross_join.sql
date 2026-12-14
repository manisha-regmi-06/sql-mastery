/*
===============================================================================
  MODULE 06 - LESSON 03: SELF JOIN AND CROSS JOIN
  Target: MySQL 8.0+ / MySQL Workbench
===============================================================================
  GOAL:
  1. `SELF JOIN`: Join a table to ITSELF using two different aliases!
     Perfect for hierarchies (teachers & their mentor teachers!).
  2. `CROSS JOIN`: Multiply every row of Table A with every row of Table B
     (no `ON` clause needed!). Perfect for generating combinations.
===============================================================================
*/

USE school_mastery;

-- ----------------------------------------------------------------------------
-- EXAMPLE 1: SELF JOIN — Who Mentors Whom?
-- Look at `teachers`: every teacher has a `mentor_id` that points to another
-- `teacher_id` in the EXACT SAME `teachers` table!
-- We pretend there are two copies of `teachers`:
--   `t` = the teacher
--   `m` = their mentor
-- We use LEFT JOIN so senior teachers (mentor_id IS NULL) still appear!
-- ----------------------------------------------------------------------------
SELECT
    CONCAT(t.first_name, ' ', t.last_name) AS teacher_name,
    t.department                           AS teacher_dept,
    COALESCE(
        CONCAT(m.first_name, ' ', m.last_name),
        'Senior Staff (No Mentor)'
    )                                      AS mentor_name
FROM teachers AS t
LEFT JOIN teachers AS m
    ON t.mentor_id = m.teacher_id
ORDER BY t.teacher_id;

/*
  LINE-BY-LINE EXPLANATION (`SELF JOIN`):
  - `FROM teachers AS t`: Represents each teacher row.
  - `LEFT JOIN teachers AS m ON t.mentor_id = m.teacher_id`:
      Joins the SAME `teachers` table a second time under alias `m` (the mentor),
      matching each teacher's `mentor_id` to their mentor's `teacher_id`.
  - `LEFT JOIN` + `COALESCE(...)`:
      Ensures senior teachers whose `mentor_id` is `NULL` still appear in the output.
*/


-- ----------------------------------------------------------------------------
-- EXAMPLE 2: SELF JOIN — Finding Classmates in the Same Homeroom!
-- Notice `s1.student_id < s2.student_id`!
-- Why `<` instead of `!=`?
--   - `!=` would match Aarav with Maya AND Maya with Aarav (duplicate pairs!).
--   - `<` guarantees each pair appears ONLY ONCE and nobody pairs with themselves!
-- ----------------------------------------------------------------------------
SELECT
    s1.homeroom,
    CONCAT(s1.first_name, ' ', s1.last_name) AS student_a,
    CONCAT(s2.first_name, ' ', s2.last_name) AS student_b
FROM students AS s1
INNER JOIN students AS s2
    ON s1.homeroom = s2.homeroom
   AND s1.student_id < s2.student_id
WHERE s1.homeroom = '8A'
ORDER BY student_a, student_b;


-- ----------------------------------------------------------------------------
-- EXAMPLE 3: CROSS JOIN — Canteen "Main + Drink" Meal Combos!
-- Suppose the canteen wants to print all possible Main + Drink combo deals
-- with a $0.50 combo discount!
-- 3 Mains x 2 Drinks = 6 total combo rows!
-- ----------------------------------------------------------------------------
SELECT
    main_item.item_name                            AS main_dish,
    drink_item.item_name                           AS drink,
    main_item.price + drink_item.price             AS regular_total,
    (main_item.price + drink_item.price) - 0.50    AS combo_deal_price,
    main_item.calories + drink_item.calories       AS total_calories
FROM canteen_menu AS main_item
CROSS JOIN canteen_menu AS drink_item
WHERE main_item.category = 'Main'
  AND drink_item.category = 'Drink'
ORDER BY combo_deal_price ASC;
