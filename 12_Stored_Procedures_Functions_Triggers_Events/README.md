# Module 12: Stored Procedures, Functions, Triggers & Events

Welcome to **Database Automation**! 🤖⚡

Up until now, *you* had to run every query manually. Now we teach MySQL how to run logic **automatically**—like a robot assistant inside the school office!

- **Stored Procedures (`CALL ...`)**: Reusable scripts saved inside the database (can take `IN`/`OUT` parameters, run `IF/ELSE`, loops, and transactions!).
- **User-Defined Functions (`SELECT my_func(...)`)**: Custom formula functions you can use right inside any `SELECT` query!
- **Triggers (`BEFORE` / `AFTER`)**: Automatic security guards that fire whenever someone `INSERT`s, `UPDATE`s, or `DELETE`s a row (great for writing to `audit_log`!).
- **Scheduled Events & JSON**: Cron-style scheduled tasks inside MySQL + working with modern `JSON` columns in MySQL 8.0.

## ⚠️ Why `DELIMITER //` Is Required in MySQL Workbench
Procedures, functions, and triggers contain semicolons (`;`) **inside** `BEGIN ... END`. If you didn't change the delimiter, MySQL Workbench would chop your procedure in half at the first `;`!
So we temporarily say `DELIMITER //`, write `END //`, and switch back with `DELIMITER ;`.

---

## Files in This Folder

| File | What You Will Learn |
| :--- | :--- |
| [`01_stored_procedures.sql`](./01_stored_procedures.sql) | `CREATE PROCEDURE`, `IN`/`OUT` parameters, `IF/ELSE`, error checking, `CALL` |
| [`02_user_defined_functions.sql`](./02_user_defined_functions.sql) | `CREATE FUNCTION`, `DETERMINISTIC`, calling your own function inside `SELECT` |
| [`03_triggers_and_audit_logs.sql`](./03_triggers_and_audit_logs.sql) | `BEFORE INSERT` & `AFTER UPDATE` triggers, `OLD` vs `NEW`, logging to `audit_log` |
| [`04_scheduled_events_and_json.sql`](./04_scheduled_events_and_json.sql) | `CREATE EVENT` (automated schedules) + MySQL 8 `JSON` extraction (`->>`, `JSON_TABLE`) |

Final Module: [`13_Capstone_Projects_and_Challenges`](../13_Capstone_Projects_and_Challenges/README.md)
