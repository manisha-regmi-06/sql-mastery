# Module 01: Database Setup & Schema Creation (`school_mastery`)

> **Prerequisite:** If you are new to SQL terms like `PRIMARY KEY`, `FOREIGN KEY`, `AUTO_INCREMENT`, `UNIQUE`, `NOT NULL`, or `DECIMAL(10, 2)`, read [`00_SQL_Theory_and_Terminology`](../00_SQL_Theory_and_Terminology/README.md) first!

## Understanding Databases and Tables
A **relational database** organizes information into structured **tables** linked by shared identifiers (keys):
- **Database (`school_mastery`)**: The top-level container holding all related tables.
- **Table (`students`, `courses`, etc.)**: A structured grid representing one entity type.
- **Row (Record)**: A single entry in a table (e.g., one student or one book loan).
- **Column (Field)**: A specific attribute stored for every row (e.g., `first_name`, `gpa`, `hire_date`).

**MySQL** is the relational database management system (RDBMS) that stores, indexes, and processes queries, while **MySQL Workbench** provides the visual IDE for writing scripts, inspecting schemas, and viewing results.

---

## Schema Overview (`school_mastery`)

| Table Name | Purpose |
| :--- | :--- |
| `teachers` | Faculty directory, departments, hire dates, salaries, and self-referencing mentorship (`mentor_id`) |
| `students` | Student profiles across grade levels, homerooms, GPAs, and canteen balances (with intentional `NULL` values for filtering practice) |
| `courses` | Course catalog (`CS-801`, `MATH-801`, etc.), assigned instructors, rooms, and capacities |
| `enrollments` | Many-to-many bridge linking students to courses by semester and numeric score |
| `school_clubs` | Extracurricular clubs, categories, meeting schedules, and faculty advisors |
| `club_members` | Student club memberships, leadership roles, and join dates |
| `library_books` | Library catalog with author, genre, publication year, and available copies |
| `book_loans` | Checkout and return history (`return_date IS NULL` indicates an active loan) |
| `canteen_menu` | Campus canteen items, categories, pricing, calories, and dietary flags |
| `canteen_orders` | Itemized student purchases with timestamps and order totals |
| `audit_log` | Change-tracking log populated by triggers in Module 12 |

---

## Setup Instructions in MySQL Workbench

1. Open **MySQL Workbench** and connect to your MySQL 8.0+ instance.
2. Open [`01_create_database_and_tables.sql`](./01_create_database_and_tables.sql) and click **Execute (⚡)** to build the database and all 11 tables.
3. Open [`02_insert_sample_data.sql`](./02_insert_sample_data.sql) and click **Execute (⚡)** to populate the sample dataset.
4. Open [`03_verify_setup.sql`](./03_verify_setup.sql) and click **Execute (⚡)** to verify the exact row count of every table.
5. Refresh (**↻**) the **Schemas** sidebar in MySQL Workbench to browse `school_mastery`.

Next Module: [`02_Select_and_Basic_Queries`](../02_Select_and_Basic_Queries/README.md)
