# SQL Mastery — Complete MySQL 8.0 & MySQL Workbench Curriculum

A comprehensive, hands-on **SQL Mastery** curriculum designed to take learners from foundational database theory and their very first `SELECT` query to mastering analytical window functions, database design, query optimization, and database automation in **MySQL 8.0+** and **MySQL Workbench**.

Every module pairs a structured concept guide (`README.md`) with cleanly formatted `.sql` scripts featuring thorough explanations—including line-by-line breakdowns below major and complex queries—built around a unified relational schema: **`school_mastery`**.

---

## Getting Started in MySQL Workbench

1. **Start with Theory (`00_SQL_Theory_and_Terminology`)**:
   - Read the three foundational guides in [`00_SQL_Theory_and_Terminology`](./00_SQL_Theory_and_Terminology/README.md) first to understand databases, tables, keys (`PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`), constraints (`NOT NULL`, `DEFAULT`, `AUTO_INCREMENT`), relationships (`1:N`, `M:N`), and MySQL data types.
2. **Initialize the Database (`01_Setup_and_Database`)**:
   - Open MySQL Workbench and connect to your local **MySQL 8.0+** server.
   - Open [`01_Setup_and_Database/01_create_database_and_tables.sql`](./01_Setup_and_Database/01_create_database_and_tables.sql) (`File -> Open SQL Script...`) and click **Execute (⚡)**.
   - Open [`01_Setup_and_Database/02_insert_sample_data.sql`](./01_Setup_and_Database/02_insert_sample_data.sql) and click **Execute (⚡)**.
   - Open [`01_Setup_and_Database/03_verify_setup.sql`](./01_Setup_and_Database/03_verify_setup.sql) and click **Execute (⚡)** to confirm all 11 tables and row counts.
3. **Progress Through Modules `02` to `13`**:
   - Read each module's `README.md` before opening its `.sql` files.
   - Read the explanation blocks below each query set, and run individual queries in MySQL Workbench using **`Ctrl + Shift + Enter`** (Windows/Linux) or **`Cmd + Shift + Enter`** (macOS).

> **Tip for Resetting Data:**  
> To restore `school_mastery` to its clean initial state at any time, simply re-run `01_Setup_and_Database/01_create_database_and_tables.sql` followed by `01_Setup_and_Database/02_insert_sample_data.sql`.

---

## Curriculum Roadmap

| Module | Folder | Topics Covered | Level |
| :--- | :--- | :--- | :--- |
| **00** | [`00_SQL_Theory_and_Terminology`](./00_SQL_Theory_and_Terminology/README.md) | Database glossary, SQL families, `PRIMARY`/`FOREIGN`/`UNIQUE` keys, `AUTO_INCREMENT`, relationships, data types | Theory |
| **01** | [`01_Setup_and_Database`](./01_Setup_and_Database/README.md) | Creating `school_mastery`, line-by-line DDL walkthrough, seeding & verifying data | Setup |
| **02** | [`02_Select_and_Basic_Queries`](./02_Select_and_Basic_Queries/README.md) | `SELECT`, column aliases (`AS`), arithmetic expressions, `DISTINCT`, `ORDER BY`, `LIMIT` & `OFFSET` | Beginner |
| **03** | [`03_Filtering_Data_with_WHERE`](./03_Filtering_Data_with_WHERE/README.md) | `WHERE`, comparison operators, `AND`/`OR`/`NOT` precedence, `IN`, `BETWEEN`, `LIKE`, `IS NULL` | Beginner |
| **04** | [`04_Conditional_Logic_and_Functions`](./04_Conditional_Logic_and_Functions/README.md) | `CASE WHEN`, string, numeric, and date/time functions, `CAST`, `COALESCE`, `NULLIF` | Beginner+ |
| **05** | [`05_Aggregate_Functions_and_Grouping`](./05_Aggregate_Functions_and_Grouping/README.md) | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING` vs `WHERE`, `WITH ROLLUP`, `GROUP_CONCAT` | Intermediate |
| **06** | [`06_Joins_and_Combining_Tables`](./06_Joins_and_Combining_Tables/README.md) | `INNER`, `LEFT`, `RIGHT`, `SELF`, and `CROSS` joins, `FULL OUTER` emulation, `UNION`/`INTERSECT`/`EXCEPT` | Intermediate |
| **07** | [`07_Subqueries_and_CTEs`](./07_Subqueries_and_CTEs/README.md) | Scalar & correlated subqueries, `EXISTS`, derived tables, `WITH` CTEs, `WITH RECURSIVE` | Intermediate+ |
| **08** | [`08_Window_Functions_Mastery`](./08_Window_Functions_Mastery/README.md) | `OVER`, `PARTITION BY`, `ROW_NUMBER`, `RANK`, `DENSE_RANK`, `NTILE`, `LAG`/`LEAD`, window frames | Advanced |
| **09** | [`09_Modifying_Data_DML_and_Transactions`](./09_Modifying_Data_DML_and_Transactions/README.md) | `INSERT`, `ON DUPLICATE KEY UPDATE`, `UPDATE`, `DELETE` vs `TRUNCATE`, `SQL_SAFE_UPDATES`, ACID Transactions | Intermediate |
| **10** | [`10_Designing_Tables_DDL_and_Constraints`](./10_Designing_Tables_DDL_and_Constraints/README.md) | Data types, `PRIMARY KEY`, `FOREIGN KEY`, `CHECK`, `UNIQUE`, `ALTER TABLE`, Normalization (1NF–3NF) | Advanced |
| **11** | [`11_Views_Indexes_and_Performance`](./11_Views_Indexes_and_Performance/README.md) | `VIEW`s, B-Tree & composite `INDEX`es, Leftmost Prefix Rule, `EXPLAIN`, `EXPLAIN ANALYZE` | Advanced |
| **12** | [`12_Stored_Procedures_Functions_Triggers_Events`](./12_Stored_Procedures_Functions_Triggers_Events/README.md) | `DELIMITER //`, Stored Procedures, User-Defined Functions, Triggers, Scheduled Events, `JSON` queries | Mastery |
| **13** | [`13_Capstone_Projects_and_Challenges`](./13_Capstone_Projects_and_Challenges/README.md) | 20 practical SQL challenges (Beginner to Mastery) + MySQL Workbench Quick Reference | Mastery |

---

## Style & Formatting Conventions

All scripts in this repository follow consistent SQL engineering standards:
1. **Uppercase SQL keywords** (`SELECT`, `FROM`, `WHERE`, `JOIN`, `GROUP BY`, `ORDER BY`).
2. **`snake_case` identifiers** for tables, columns, and aliases (`student_id`, `first_name`, `canteen_orders`).
3. **Structured indentation** with clear spacing between query sets.
4. **Explicit semicolons (`;`)** terminating every statement for clean execution in MySQL Workbench.
5. **Line-by-line comment explanations** below major/complex queries to clarify how each clause executes and help avoid common beginner pitfalls.

Begin with [`00_SQL_Theory_and_Terminology`](./00_SQL_Theory_and_Terminology/README.md).
