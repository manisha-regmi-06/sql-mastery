# Module 11: Views, Indexes & Query Performance

When a school grows from 16 students to 16,000,000 students, **how** you organize and index your tables makes the difference between a query finishing in **0.002 seconds** vs **20 seconds**! ⚡

In this module you will master:
- **`VIEW`s**: Saved virtual tables that hide complex `JOIN`s or sensitive columns (like teacher salaries!).
- **`INDEX`es**: Think of the **Index at the back of a textbook**—instead of flipping through all 500 pages to find "Photosynthesis", you jump straight to page 214!
- **`EXPLAIN` & `EXPLAIN ANALYZE`**: X-ray vision in MySQL Workbench to see *how* MySQL actually executes your query!

---

## Files in This Folder

| File | What You Will Learn |
| :--- | :--- |
| [`01_views_create_update_drop.sql`](./01_views_create_update_drop.sql) | `CREATE OR REPLACE VIEW`, querying views, security views, and `DROP VIEW` |
| [`02_indexes_btree_and_composite.sql`](./02_indexes_btree_and_composite.sql) | Creating single-column & composite indexes, and the **Leftmost Prefix Rule** |
| [`03_explain_and_query_optimization.sql`](./03_explain_and_query_optimization.sql) | Using `EXPLAIN`, spotting Full Table Scans (`ALL`), and avoiding index-killing traps |

Next Module: [`12_Stored_Procedures_Functions_Triggers_Events`](../12_Stored_Procedures_Functions_Triggers_Events/README.md)
