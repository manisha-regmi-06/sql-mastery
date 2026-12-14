# Module 07: Subqueries & Common Table Expressions (CTEs)

Sometimes one question needs a **two-step answer**!
For example: *"Which students have a GPA higher than the school's average GPA?"*
- Step 1: Find the school's average GPA (say, `3.52`).
- Step 2: Find all students where `gpa > 3.52`.

Instead of running two separate queries and typing `3.52` by hand, we can put **a query inside another query** (a **Subquery**), OR give Step 1 a clean temporary name using a **CTE (`WITH ...`)**!

## Why Professional SQL Engineers Love CTEs (`WITH`)
Subqueries nested inside subqueries get messy fast (like Russian nesting dolls!). **CTEs** (available in MySQL 8.0+) let you write queries **top-to-bottom like a recipe**:
1. First, prepare `step_one`
2. Next, prepare `step_two`
3. Finally, `SELECT` your answer!

---

## Files in This Folder

| File | What You Will Learn |
| :--- | :--- |
| [`01_scalar_and_column_subqueries.sql`](./01_scalar_and_column_subqueries.sql) | Subqueries returning 1 value (`=`, `>`) or 1 column (`IN`, `ANY`, `ALL`) |
| [`02_correlated_subqueries_and_exists.sql`](./02_correlated_subqueries_and_exists.sql) | Row-by-row subqueries, `EXISTS`, and `NOT EXISTS` |
| [`03_derived_tables_in_from.sql`](./03_derived_tables_in_from.sql) | Using a subquery as a temporary table inside `FROM (...) AS alias` |
| [`04_common_table_expressions_cte.sql`](./04_common_table_expressions_cte.sql) | Clean, readable multi-step queries using `WITH` |
| [`05_recursive_ctes.sql`](./05_recursive_ctes.sql) | `WITH RECURSIVE` to generate sequences & climb the teacher mentorship tree! |

Next Module: [`08_Window_Functions_Mastery`](../08_Window_Functions_Mastery/README.md)
