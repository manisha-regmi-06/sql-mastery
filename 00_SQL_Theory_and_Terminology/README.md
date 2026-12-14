# Module 00: SQL Theory, Terminology & Database Foundations

Before writing a single line of SQL or creating a database, it helps to understand **what the words mean** and **how relational databases actually fit together**.

This module is a complete, beginner-friendly theory guide designed to eliminate the most common points of confusion before you open **MySQL Workbench**.

---

## Reading Order

| File | What You Will Learn |
| :--- | :--- |
| [`01_database_fundamentals_and_glossary.md`](./01_database_fundamentals_and_glossary.md) | What SQL, MySQL, and MySQL Workbench are; tables, rows, columns, `NULL`, `DDL`/`DML`/`DQL`/`TCL`, and common SQL keywords |
| [`02_keys_constraints_and_relationships.md`](./02_keys_constraints_and_relationships.md) | `PRIMARY KEY`, `AUTO_INCREMENT`, `FOREIGN KEY` (`CASCADE` / `SET NULL` / `RESTRICT`), `UNIQUE`, `NOT NULL`, `DEFAULT`, `CHECK`, and `1:1` / `1:N` / `M:N` relationships |
| [`03_mysql_data_types_explained.md`](./03_mysql_data_types_explained.md) | Every common MySQL data type (`INT`, `TINYINT`, `DECIMAL`, `VARCHAR`, `CHAR`, `DATE`, `DATETIME`, `TIMESTAMP`, `BOOLEAN`, `ENUM`, `JSON`) and when to use each |

---

## Why Read This First?
When learners jump straight into `CREATE TABLE` scripts, keywords like `INT AUTO_INCREMENT PRIMARY KEY`, `DECIMAL(10, 2)`, `ON DELETE SET NULL`, or `VARCHAR(50) NOT NULL` can look intimidating. After reading the three guides above, every line in Module 01 will make immediate sense.

Next Module: [`01_Setup_and_Database`](../01_Setup_and_Database/README.md)
