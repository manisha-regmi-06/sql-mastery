# Module 09: Modifying Data (DML) & Transactions

So far, we have only **read** data with `SELECT`. Now it's time to **change** data safely using **DML (Data Manipulation Language)**:
- **`INSERT`** — add new rows
- **`UPDATE`** — edit existing rows
- **`DELETE`** — remove rows
- **Transactions (`START TRANSACTION`, `COMMIT`, `ROLLBACK`)** — wrap risky changes in an "Undo button"!

## ⚠️ Important MySQL Workbench Feature: Safe Updates Mode
By default, MySQL Workbench turns ON **Safe Updates** (`SQL_SAFE_UPDATES = 1`).
If you try to run `UPDATE` or `DELETE` *without* a Primary Key in the `WHERE` clause (to protect you from accidentally wiping a whole table!), Workbench blocks it with **Error Code 1175**.
In Lesson 02 and Lesson 03, you'll learn how to work cleanly with Safe Updates AND how we use a **practice copy table** so we don't mess up our clean `school_mastery` data!

---

## Files in This Folder

| File | What You Will Learn |
| :--- | :--- |
| [`01_insert_into_and_insert_select.sql`](./01_insert_into_and_insert_select.sql) | Single/multi-row `INSERT`, `INSERT ... SELECT`, `INSERT IGNORE`, `ON DUPLICATE KEY UPDATE` |
| [`02_update_safely.sql`](./02_update_safely.sql) | `UPDATE ... SET ... WHERE`, `SQL_SAFE_UPDATES`, and `UPDATE` with `JOIN` |
| [`03_delete_vs_truncate.sql`](./03_delete_vs_truncate.sql) | `DELETE` vs `TRUNCATE`, `DELETE` with `JOIN`, and why `WHERE` comes FIRST! |
| [`04_transactions_commit_rollback.sql`](./04_transactions_commit_rollback.sql) | ACID Transactions, `COMMIT`, `ROLLBACK`, and `SAVEPOINT` for safe canteen transfers |

Next Module: [`10_Designing_Tables_DDL_and_Constraints`](../10_Designing_Tables_DDL_and_Constraints/README.md)
