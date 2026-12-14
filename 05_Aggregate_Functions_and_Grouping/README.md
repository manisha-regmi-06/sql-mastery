# Module 05: Aggregate Functions & Grouping (`GROUP BY` / `HAVING`)

Up to now, every query returned **one output row per table row**.
What if the Principal asks:
- *"How many students are in each homeroom?"*
- *"What is the average GPA per grade level?"*
- *"Which canteen items earned more than $10 total?"*

That's **Aggregation**: squishing many rows down into summary numbers using `COUNT`, `SUM`, `AVG`, `MIN`, and `MAX`!

## SQL Execution Order (Super Important Concept!)
You **write** a query in this order:
`SELECT` -> `FROM` -> `WHERE` -> `GROUP BY` -> `HAVING` -> `ORDER BY` -> `LIMIT`

But MySQL **runs** your query in THIS order:
1. `FROM` (pick the table)
2. `WHERE` (throw out unwanted individual rows *before* grouping)
3. `GROUP BY` (put remaining rows into buckets)
4. `HAVING` (throw out unwanted *buckets/groups*)
5. `SELECT` (calculate the columns/aggregates)
6. `ORDER BY` (sort the summary rows)
7. `LIMIT` (cut off the list)

---

## Files in This Folder

| File | What You Will Learn |
| :--- | :--- |
| [`01_aggregate_functions_basics.sql`](./01_aggregate_functions_basics.sql) | `COUNT(*)`, `COUNT(col)`, `COUNT(DISTINCT col)`, `SUM`, `AVG`, `MIN`, `MAX` |
| [`02_group_by_single_and_multiple.sql`](./02_group_by_single_and_multiple.sql) | Creating buckets with `GROUP BY`, multi-column grouping, and the Golden Rule of `GROUP BY` |
| [`03_having_vs_where.sql`](./03_having_vs_where.sql) | Filtering rows (`WHERE`) vs filtering groups (`HAVING`), plus conditional counting (`SUM(CASE...)`) |
| [`04_rollup_and_summary_rows.sql`](./04_rollup_and_summary_rows.sql) | Automatic grand totals with `WITH ROLLUP` and combining lists with `GROUP_CONCAT` |

Next Module: [`06_Joins_and_Combining_Tables`](../06_Joins_and_Combining_Tables/README.md)
