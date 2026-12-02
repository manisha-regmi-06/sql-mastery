\# 00 — Master Practice Database (`sql\_mastery\_db`)



This folder contains the foundational database schema (`DDL`) and sample dataset (`DML`) used across every module in the \*\*SQL Mastery\*\* repository. Built for \*\*MySQL 8.0+\*\*.



\---



\## Files in This Folder



| File | Type | Purpose |

| :--- | :--- | :--- |

| `01\_schema\_ddl.sql` | Schema (`DDL`) | Creates `sql\_mastery\_db` and defines all 6 relational tables, primary/foreign keys, data types, and integrity constraints |

| `02\_seed\_data.sql` | Seed Data (`DML`) | Populates all 6 tables with realistic E-Commerce \& HR sample records (including edge cases like `NULL` values and unmatched rows) |



\---



\## Database Architecture \& Relationships



The database models a realistic B2B E-Commerce \& HR Operations company with \*\*6 interconnected tables\*\*:



```text

departments ──< employees (self-referencing manager\_id)

&#x20;                   │

customers   ──< orders ──< order\_items >── products

