# Module 08: Window Functions Mastery (MySQL 8.0+)

Welcome to one of the most loved features in modern SQL: **Window Functions**! 🚀

## `GROUP BY` vs Window Functions (`OVER (...)`)
- **`GROUP BY`** squishes 10 students in homeroom `8A` down into **1 summary row** (you lose individual student names!).
- **Window Functions** keep **all 10 student rows** AND attach a group calculation (like homeroom average, class rank, or running total) right next to each student!

Think of `OVER (...)` as opening a "window" to peek at neighboring rows without collapsing your table.

---

## Files in This Folder

| File | What You Will Learn |
| :--- | :--- |
| [`01_over_partition_and_order.sql`](./01_over_partition_and_order.sql) | `OVER()`, `PARTITION BY`, and comparing individual vs group stats |
| [`02_ranking_functions.sql`](./02_ranking_functions.sql) | `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()`, and `NTILE()` (leaderboards & ties!) |
| [`03_value_functions_lag_lead.sql`](./03_value_functions_lag_lead.sql) | `LAG()`, `LEAD()`, `FIRST_VALUE()`, `LAST_VALUE()` (semester score progress!) |
| [`04_running_totals_and_frames.sql`](./04_running_totals_and_frames.sql) | Running totals & moving averages using `ROWS BETWEEN ...` |

Next Module: [`09_Modifying_Data_DML_and_Transactions`](../09_Modifying_Data_DML_and_Transactions/README.md)
