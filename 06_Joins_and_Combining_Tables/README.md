# Module 06: `JOIN`s and Combining Tables

Right now, `enrollments` only stores `student_id = 1` and `course_id = 1`.
How do we show the actual student's **name** (`Aarav Patel`) next to the **course title** (`Intro to Databases & SQL`) and the **teacher's name** (`Eleanor Vance`)?

With **`JOIN`s**! 🧩 Think of two tables like puzzle pieces that snap together using matching IDs (`Primary Key` = `Foreign Key`).

## Quick Visual Guide to Joins
- **`INNER JOIN`**: Keep **only** rows that match in **both** tables (like the middle overlap of a Venn diagram).
- **`LEFT JOIN`**: Keep **every** row from the Left table, plus matching rows from the Right table (if no match, Right columns show `NULL`).
- **`RIGHT JOIN`**: Keep **every** row from the Right table, plus matching rows from the Left table.
- **`SELF JOIN`**: Join a table to **itself** (e.g., Teacher paired with their Mentor Teacher!).
- **`CROSS JOIN`**: Every row of A paired with every row of B (all possible combinations).
- **`FULL OUTER JOIN` (Emulated)**: MySQL doesn't have a `FULL OUTER JOIN` keyword, so we combine `LEFT JOIN ... UNION RIGHT JOIN ...`!

---

## Files in This Folder

| File | What You Will Learn |
| :--- | :--- |
| [`01_inner_join.sql`](./01_inner_join.sql) | Connecting 2, 3, and 4 tables with `INNER JOIN` and table aliases |
| [`02_left_and_right_join.sql`](./02_left_and_right_join.sql) | Finding missing/unmatched records (`LEFT JOIN` + `IS NULL`), `RIGHT JOIN` |
| [`03_self_join_and_cross_join.sql`](./03_self_join_and_cross_join.sql) | Teacher mentorship hierarchy (`SELF JOIN`) & combo meals (`CROSS JOIN`) |
| [`04_full_outer_join_emulation.sql`](./04_full_outer_join_emulation.sql) | How to achieve a `FULL OUTER JOIN` cleanly in MySQL |
| [`05_set_operations_union_intersect_except.sql`](./05_set_operations_union_intersect_except.sql) | Stacking results vertically with `UNION`, `UNION ALL`, `INTERSECT`, and `EXCEPT` |

Next Module: [`07_Subqueries_and_CTEs`](../07_Subqueries_and_CTEs/README.md)
