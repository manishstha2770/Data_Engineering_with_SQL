# Lab 4 · Dates & CASE Expressions

⬅️ [Lab 3: Joins](03_joins.md) · ➡️ [Lab 5: Subqueries & CTEs](05_subqueries_ctes.md)

## 🎯 Objectives
- Group data by time period with `DATE_TRUNC`
- Extract parts of a date with `EXTRACT`
- Create categories with `CASE WHEN`

## 🧠 Concepts
| Function | Example | Result |
|---|---|---|
| `DATE_TRUNC('month', ts)` | `2023-03-17 14:02` | `2023-03-01` |
| `EXTRACT(month FROM ts)` | `2023-03-17` | `3` |
| `ts::DATE` | `2023-03-17 14:02` | `2023-03-17` |
| `STRFTIME(ts, '%Y-%m')` | `2023-03-17` | `'2023-03'` |

`CASE` works like if/else: it checks the conditions **top to bottom** and returns the first match.

## 🪜 Step-by-step

### Step 1: Monthly posting trend
```sql
SELECT
    DATE_TRUNC('month', job_posted_date) AS month,
    COUNT(*) AS postings
FROM job_postings_fact
GROUP BY month
ORDER BY month;
```
> DuckDB lets you use the `SELECT` alias (`month`) in `GROUP BY`, which saves typing.

### Step 2: Salary bands
```sql
SELECT
    CASE
        WHEN salary_year_avg <  60000 THEN 'Low'
        WHEN salary_year_avg < 120000 THEN 'Mid'
        ELSE 'High'
    END AS salary_band,
    COUNT(*) AS postings
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
GROUP BY salary_band
ORDER BY postings DESC;
```
Because conditions are checked in order, the "Mid" condition doesn't need `>= 60000`.

### Step 3: Location categories
```sql
SELECT
    CASE
        WHEN job_location = 'Anywhere'       THEN 'Remote'
        WHEN job_location ILIKE '%New York%' THEN 'Local (NY)'
        ELSE 'Onsite'
    END AS location_category,
    COUNT(*) AS postings
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
GROUP BY location_category;
```

## 📸 Result
![Dates and CASE](../screenshots/04_dates_and_case.png)

## ✍️ Try it yourself
1. Which day of the week (`DAYNAME(job_posted_date)`) gets the most postings?
2. Count the Data Analyst postings per **quarter**.
3. Label each job "Has insurance" or "No insurance" using `job_health_insurance`, and count both groups.

<details><summary>Show solutions</summary>

```sql
-- 1
SELECT DAYNAME(job_posted_date) AS weekday, COUNT(*) AS postings
FROM job_postings_fact
GROUP BY weekday
ORDER BY postings DESC;

-- 2
SELECT EXTRACT(quarter FROM job_posted_date) AS quarter, COUNT(*) AS postings
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
GROUP BY quarter
ORDER BY quarter;

-- 3
SELECT
    CASE WHEN job_health_insurance THEN 'Has insurance' ELSE 'No insurance' END AS insurance,
    COUNT(*) AS postings
FROM job_postings_fact
GROUP BY insurance;
```
</details>

📄 Full code: [`sql/04_dates_and_case.sql`](../sql/04_dates_and_case.sql)
