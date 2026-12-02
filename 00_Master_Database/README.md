# 00 — Master Practice Database (`sql_mastery_db`)

This folder contains the foundational database schema (`DDL`) and sample dataset (`DML`) used across every module (`01` through `10`) in the **SQL Mastery** repository. Built for **MySQL 8.0+**.

---

## Files in This Folder

| File | Type | Execution Order | What It Does |
| :--- | :--- | :--- | :--- |
| **`01_schema_ddl.sql`** | Schema (`DDL`) | **Run 1st** | Drops any old version of `sql_mastery_db`, creates a fresh database, and builds all 6 tables with primary keys, foreign keys, data types, and validation rules |
| **`02_seed_data.sql`** | Seed Data (`DML`) | **Run 2nd** | Inserts realistic B2B E-Commerce & HR sample records into all 6 tables so you can immediately practice querying |

---

## How to Use These `.sql` Files (Step-by-Step)

### Method 1: Using MySQL Workbench (Recommended)
1. Open **MySQL Workbench** and connect to your local MySQL server.
2. **Create the database and tables:**
   * Click **File → Open SQL Script...** (or press `Ctrl + Shift + O`).
   * Select `00_Master_Database/01_schema_ddl.sql` and click **Open**.
   * Click the **Lightning Bolt icon** (`⚡`, without the cursor) or press `Ctrl + Shift + Enter` to execute the entire script.
3. **Load the sample data:**
   * Open `00_Master_Database/02_seed_data.sql` in the same way.
   * Click the **Lightning Bolt icon** (`⚡`) to insert all sample records.
4. **Verify your setup:**
   * In the left **Navigator → Schemas** panel, click the **Refresh** button (`↻`).
   * Expand **`sql_mastery_db` → Tables** to confirm all 6 tables (`departments`, `employees`, `customers`, `products`, `orders`, `order_items`) are listed.

### Method 2: Using MySQL Command Line / Git Bash
```bash
mysql -u root -p < 00_Master_Database/01_schema_ddl.sql
mysql -u root -p < 00_Master_Database/02_seed_data.sql
