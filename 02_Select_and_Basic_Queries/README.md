# Module 02: `SELECT` and Basic Queries

Welcome to your first real SQL coding lesson! 🌟

In SQL, **90% of the time** you are asking the database a question to read information—just like looking up a classmate's homeroom or finding the cheapest snack in the canteen. To ask a question, we write a **`SELECT` query**.

## The Golden Pattern of a Basic Query
```sql
SELECT column1, column2
FROM table_name
ORDER BY column1 ASC
LIMIT 5;
```
Read it like plain English:
> "**SELECT** these columns **FROM** this table, **ORDER** them **BY** this column, and **LIMIT** the answer to 5 rows."

---

## Files in This Folder

| File | What You Will Learn |
| :--- | :--- |
| [`01_select_all_and_columns.sql`](./01_select_all_and_columns.sql) | Using `SELECT *` vs picking specific columns |
| [`02_column_aliases_and_expressions.sql`](./02_column_aliases_and_expressions.sql) | Renaming output columns with `AS` and doing quick math (`+`, `-`, `*`, `/`) |
| [`03_select_distinct.sql`](./03_select_distinct.sql) | Removing duplicate rows with `DISTINCT` |
| [`04_sorting_with_order_by.sql`](./04_sorting_with_order_by.sql) | Sorting A–Z, Z–A, highest-to-lowest, and multi-column sorting (`ASC`, `DESC`) |
| [`05_limiting_results_limit_offset.sql`](./05_limiting_results_limit_offset.sql) | Getting the "Top 3" and building pages of results (`LIMIT` and `OFFSET`) |

---

## MySQL Workbench Execution Tips
- Place your cursor inside **one** query and press **`Ctrl + Shift + Enter`** (Windows/Linux) or **`Cmd + Shift + Enter`** (macOS) to execute just that statement.
- Always terminate each SQL statement with a semicolon (`;`).

Next Module: [`03_Filtering_Data_with_WHERE`](../03_Filtering_Data_with_WHERE/README.md)
