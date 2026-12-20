# Lab 6 · Window Functions

⬅️ [Lab 5: Subqueries & CTEs](05_subqueries_ctes.md) · ➡️ [Lab 7: Project](07_project_analysis.md)

## 🎯 Objectives
- Rank rows within groups with `RANK()` and `ROW_NUMBER()`
- Filter window results with DuckDB's `QUALIFY`
- Compute running totals

## 🧠 Concepts
A window function computes a value **across related rows without collapsing them**, unlike `GROUP BY`.
```sql
function() OVER (PARTITION BY <group> ORDER BY <sort>)
```
| Function | Ties (e.g. 100, 100, 90) |
|---|---|
| `ROW_NUMBER()` | 1, 2, 3 (always unique) |
| `RANK()` | 1, 1, 3 (skips a number) |
| `DENSE_RANK()` | 1, 1, 2 (no gaps) |

Window functions run **after** `WHERE`, so you can't filter on them in `WHERE`. Use a subquery or `QUALIFY` instead.

## 🪜 Step-by-step

### Step 1: Top 3 salaries per role (subquery)
```sql
SELECT *
FROM (
    SELECT
        job_title_short,
        job_title,
        salary_year_avg,
        RANK() OVER (PARTITION BY job_title_short ORDER BY salary_year_avg DESC) AS rnk
    FROM job_postings_fact
    WHERE salary_year_avg IS NOT NULL
)
WHERE rnk <= 3
ORDER BY job_title_short, rnk;
```

### Step 2: The same with QUALIFY (DuckDB shortcut)
```sql
SELECT job_title_short, job_title, salary_year_avg
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
QUALIFY ROW_NUMBER() OVER (PARTITION BY job_title_short ORDER BY salary_year_avg DESC) = 1;
```
`QUALIFY` filters on window results the way `HAVING` filters on aggregates.

### Step 3: Running total
```sql
SELECT
    month,
    postings,
    SUM(postings) OVER (ORDER BY month) AS running_total
FROM (
    SELECT DATE_TRUNC('month', job_posted_date) AS month, COUNT(*) AS postings
    FROM job_postings_fact
    GROUP BY month
)
ORDER BY month;
```
An `OVER (ORDER BY …)` without `PARTITION BY` accumulates from the first row up to the current one.

## 📸 Result
![Window Functions](../screenshots/06_window_functions.png)

## ✍️ Try it yourself
1. For each country, find the single highest-paying Data Analyst job.
2. Show the monthly postings together with the **change from the previous month**, using `LAG()`.

<details><summary>Show solutions</summary>

```sql
-- 1
SELECT job_country, job_title, salary_year_avg
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst' AND salary_year_avg IS NOT NULL
QUALIFY ROW_NUMBER() OVER (PARTITION BY job_country ORDER BY salary_year_avg DESC) = 1
ORDER BY salary_year_avg DESC;

-- 2
WITH monthly AS (
    SELECT DATE_TRUNC('month', job_posted_date) AS month, COUNT(*) AS postings
    FROM job_postings_fact
    GROUP BY month
)
SELECT month, postings,
       postings - LAG(postings) OVER (ORDER BY month) AS change
FROM monthly
ORDER BY month;
```
</details>

📄 Full code: [`sql/06_window_functions.sql`](../sql/06_window_functions.sql)
