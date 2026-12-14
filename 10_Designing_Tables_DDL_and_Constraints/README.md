# Module 10: Designing Tables (DDL), Constraints & Normalization

Now you stop being just a database *user* and become a database **Architect**! 🏗️

**DDL (Data Definition Language)** is how you build, edit, and organize tables:
- `CREATE TABLE` — design a brand-new table
- `ALTER TABLE` — add/rename/modify/remove columns
- `DROP TABLE` — remove a table completely
- **Constraints** — guardrails that prevent bad data (like a GPA of `99.5` or an age of `-5`) from ever entering your table!
- **Normalization (1NF, 2NF, 3NF)** — organizing messy spreadsheets into clean, bug-free relational tables.

---

## Files in This Folder

| File | What You Will Learn |
| :--- | :--- |
| [`01_data_types_and_create_table.sql`](./01_data_types_and_create_table.sql) | Choosing the right MySQL types (`INT`, `DECIMAL` vs `FLOAT`, `VARCHAR`, `DATE`, `ENUM`, `JSON`) |
| [`02_constraints_pk_fk_check_unique.sql`](./02_constraints_pk_fk_check_unique.sql) | `PRIMARY KEY`, `FOREIGN KEY` (`ON DELETE CASCADE`/`SET NULL`), `UNIQUE`, `CHECK`, `DEFAULT`, `NOT NULL` |
| [`03_alter_and_drop_tables.sql`](./03_alter_and_drop_tables.sql) | `ALTER TABLE` (adding, modifying, renaming, dropping columns & constraints) |
| [`04_normalization_1nf_2nf_3nf.sql`](./04_normalization_1nf_2nf_3nf.sql) | Fixing a messy spreadsheet step-by-step through 1NF -> 2NF -> 3NF! |

Next Module: [`11_Views_Indexes_and_Performance`](../11_Views_Indexes_and_Performance/README.md)
