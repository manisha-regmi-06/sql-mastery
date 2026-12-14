# Module 03: Filtering Data with `WHERE`

Without filtering, `SELECT` returns every row in a table. The **`WHERE` clause** narrows results down to only the rows that satisfy a given condition—for example, students in `grade_level = 8` with a GPA above `3.75`, or library loans that have not yet been returned.

## Standard Query Structure
```sql
SELECT columns
FROM table_name
WHERE condition
ORDER BY column;
```
> **Clause Order:** `SELECT` -> `FROM` -> `WHERE` -> `ORDER BY` -> `LIMIT`.

---

## Files in This Folder

| File | What You Will Learn |
| :--- | :--- |
| [`01_comparison_operators.sql`](./01_comparison_operators.sql) | `=`, `!=` / `<>`, `<`, `>`, `<=`, `>=` |
| [`02_logical_operators_and_or_not.sql`](./02_logical_operators_and_or_not.sql) | Combining conditions with `AND`, `OR`, `NOT`, and why `( )` parentheses save you from bugs! |
| [`03_in_and_between.sql`](./03_in_and_between.sql) | Clean shortcuts for lists (`IN`) and ranges (`BETWEEN`) |
| [`04_like_and_wildcards.sql`](./04_like_and_wildcards.sql) | Pattern matching on text (`LIKE`, `%`, `_`, `ESCAPE`) |
| [`05_working_with_null.sql`](./05_working_with_null.sql) | Why `= NULL` NEVER works, and how to use `IS NULL`, `IS NOT NULL`, `IFNULL`, and `COALESCE` |

Next Module: [`04_Conditional_Logic_and_Functions`](../04_Conditional_Logic_and_Functions/README.md)
