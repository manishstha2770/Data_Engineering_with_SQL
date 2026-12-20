# Lab 2 · Aggregations

⬅️ [Lab 1: Basics](01_basics.md) · ➡️ [Lab 3: Joins](03_joins.md)

## 🎯 Objectives
- Summarize data with `COUNT`, `AVG`, `MIN`, `MAX` and `SUM`
- Group rows with `GROUP BY`
- Filter groups with `HAVING`

## 🧠 Concepts
- **Aggregate functions** collapse many rows into one value.
- `GROUP BY` produces **one row per group**. Every non-aggregated column in `SELECT` must also appear in `GROUP BY`.
- `WHERE` filters **rows before** grouping; `HAVING` filters **groups after** aggregation.
- Aggregates skip NULLs, except `COUNT(*)`, which counts every row.

## 🪜 Step-by-step

### Step 1: Statistics per role
```sql
SELECT
    job_title_short,
    COUNT(*)                         AS total_postings,
    ROUND(AVG(salary_year_avg), 0)   AS avg_salary,
    MIN(salary_year_avg)             AS min_salary,
    MAX(salary_year_avg)             AS max_salary
FROM job_postings_fact
GROUP BY job_title_short
ORDER BY total_postings DESC;
```
`ROUND(x, 0)` removes the decimals so the numbers are easier to read.

### Step 2: Filter groups with HAVING
```sql
SELECT job_country, COUNT(*) AS postings
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'   -- row filter
GROUP BY job_country
HAVING COUNT(*) > 1000                   -- group filter
ORDER BY postings DESC;
```

### Step 3: Percentages with a window over an aggregate
```sql
SELECT
    job_work_from_home,
    COUNT(*) AS postings,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct
FROM job_postings_fact
GROUP BY job_work_from_home;
```
`SUM(COUNT(*)) OVER ()` gives the grand total across all groups (see [Lab 6](06_window_functions.md)). Multiplying by `100.0` makes the division decimal instead of integer.

## 📸 Result
![Aggregations](../screenshots/02_aggregations.png)

## ✍️ Try it yourself
1. Which `job_schedule_type` has the most postings?
2. What is the average hourly salary (`salary_hour_avg`) per role? Show only the roles that have one.
3. List the countries where the average Data Analyst salary is above $100,000.

<details><summary>Show solutions</summary>

```sql
-- 1
SELECT job_schedule_type, COUNT(*) AS postings
FROM job_postings_fact
GROUP BY job_schedule_type
ORDER BY postings DESC;

-- 2
SELECT job_title_short, ROUND(AVG(salary_hour_avg), 2) AS avg_hourly
FROM job_postings_fact
WHERE salary_hour_avg IS NOT NULL
GROUP BY job_title_short
ORDER BY avg_hourly DESC;

-- 3
SELECT job_country, ROUND(AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
GROUP BY job_country
HAVING AVG(salary_year_avg) > 100000
ORDER BY avg_salary DESC;
```
</details>

📄 Full code: [`sql/02_aggregations.sql`](../sql/02_aggregations.sql)
