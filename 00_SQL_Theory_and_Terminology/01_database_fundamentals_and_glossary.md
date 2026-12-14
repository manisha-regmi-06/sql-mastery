# 01. Database Fundamentals, Terminology & Common SQL Keywords

## 1. SQL vs. MySQL vs. MySQL Workbench
First-time learners often confuse these three names. Here is how they fit together:

| Term | What It Actually Is | Everyday Analogy |
| :--- | :--- | :--- |
| **SQL** (*Structured Query Language*) | The universal **language** used to talk to relational databases. | English or Spanish (the language). |
| **MySQL** | The **database server / engine** that stores data on disk, secures it, and runs your SQL commands. | The smart librarian running the library. |
| **MySQL Workbench** | The **visual desktop application** where you type SQL scripts, browse tables, and inspect query results. | The desk and computer screen you use to talk to the librarian. |

---

## 2. Core Building Blocks of a Database

- **Database (or Schema)**: In MySQL, `CREATE DATABASE` and `CREATE SCHEMA` are synonyms. It is the top-level folder/container that holds all related tables, views, functions, and procedures (e.g., `school_mastery`).
- **Table**: A structured grid inside a database that stores records about **one specific subject** (e.g., `students`, `teachers`, `library_books`).
- **Column (Field / Attribute)**: A vertical category in a table describing one piece of information (e.g., `first_name`, `gpa`, `date_of_birth`). Every value in a column must share the same **data type**.
- **Row (Record / Tuple)**: A single horizontal entry in a table representing one complete item (e.g., one specific student: Aarav Patel, ID `1`, homeroom `8A`).
- **`NULL`**: A special marker meaning **"unknown, missing, or not applicable."**
  - `NULL` is **not** `0`.
  - `NULL` is **not** an empty text string `''`.
  - Because `NULL` means "unknown," you can never test it with `= NULL`. You must use `IS NULL` or `IS NOT NULL`.

---

## 3. The Five Families of SQL Commands
SQL keywords are grouped into five categories depending on what they do:

| Family | Full Name | Purpose | Common Keywords |
| :--- | :--- | :--- | :--- |
| **DQL** | Data Query Language | Reading and retrieving data | `SELECT` |
| **DDL** | Data Definition Language | Creating, changing, or deleting structures (databases/tables) | `CREATE`, `ALTER`, `DROP`, `TRUNCATE` |
| **DML** | Data Manipulation Language | Adding, editing, or removing rows inside tables | `INSERT`, `UPDATE`, `DELETE` |
| **TCL** | Transaction Control Language | Grouping changes into all-or-nothing units | `START TRANSACTION`, `COMMIT`, `ROLLBACK`, `SAVEPOINT` |
| **DCL** | Data Control Language | Managing user permissions and access | `GRANT`, `REVOKE` |

---

## 4. Essential SQL Keywords Quick Glossary

Before you run your first script, familiarize yourself with the most frequent keywords you will see throughout this repository:

- **`USE db_name;`** — Selects which database your upcoming queries will run against.
- **`SELECT`** — Chooses which columns or calculations you want displayed in the output.
- **`FROM`** — Specifies which table(s) to pull data from.
- **`WHERE`** — Filters individual rows before any grouping happens; only rows where the condition is `TRUE` survive.
- **`AS`** — Assigns a temporary, readable nickname (an **alias**) to a column or table inside a query.
- **`DISTINCT`** — Removes duplicate values/rows from the query output.
- **`ORDER BY`** — Sorts results ascending (`ASC`, default) or descending (`DESC`).
- **`LIMIT` / `OFFSET`** — Caps the number of rows returned (`LIMIT`) and optionally skips rows (`OFFSET`).
- **`GROUP BY`** — Combines rows sharing the same value into summary buckets so aggregate functions (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`) can summarize each group.
- **`HAVING`** — Filters entire groups *after* `GROUP BY` has run (unlike `WHERE`, which filters individual rows *before* `GROUP BY`).
- **`JOIN` (`INNER`, `LEFT`, `RIGHT`, `CROSS`)** — Connects rows from two or more tables using matching key columns.
- **`UNION` / `UNION ALL`** — Stacks the rows of two `SELECT` queries vertically into one result.
- **`WITH` (CTE)** — Defines a named temporary query block at the top of a statement to keep complex multi-step queries readable.
- **`OVER (...)`** — Turns an aggregate or ranking function into a **Window Function** that computes values across related rows without collapsing them.
- **`INSERT INTO` / `UPDATE` / `DELETE`** — Adds new rows, modifies existing rows, or removes rows from a table.
- **`CREATE` / `ALTER` / `DROP`** — Builds a new database/table, modifies an existing table's structure, or deletes a table/database permanently.
- **`DELIMITER //`** — Temporarily changes the statement-ending symbol in MySQL Workbench so multi-line Stored Procedures, Functions, and Triggers (which contain inner `;` semicolons) execute cleanly as one unit.
