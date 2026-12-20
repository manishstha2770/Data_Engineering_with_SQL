# Lab 5 · Subqueries & CTEs

⬅️ [Lab 4: Dates & CASE](04_dates_and_case.md) · ➡️ [Lab 6: Window Functions](06_window_functions.md)

## 🎯 Objectives
- Nest one query inside another (a **subquery**)
- Write readable multi-step logic with **CTEs** (`WITH`)
- Understand **correlated** subqueries

## 🧠 Concepts
| | Subquery | CTE |
|---|---|---|
| Syntax | `(SELECT …)` inside another query | `WITH name AS (SELECT …)` at the top |
| Reuse | Must be repeated each time | Referenced by name, can be reused |
| Readability | Hard to read when nested deeply | Reads top to bottom like steps |

A **correlated subquery** refers to the outer query, so it is re-evaluated for each outer row.

## 🪜 Step-by-step

### Step 1: Subquery in WHERE ... IN
```sql
SELECT name
FROM company_dim
WHERE company_id IN (
    SELECT company_id
    FROM job_postings_fact
    WHERE job_no_degree_mention = TRUE
)
LIMIT 20;
```
The inner query returns a list of company IDs, and the outer query keeps the companies in that list.

### Step 2: The same idea as a CTE plus a JOIN
```sql
WITH company_job_count AS (
    SELECT company_id, COUNT(*) AS total_jobs
    FROM job_postings_fact
    GROUP BY company_id
)
SELECT c.name, cjc.total_jobs
FROM company_dim AS c
JOIN company_job_count AS cjc ON c.company_id = cjc.company_id
ORDER BY cjc.total_jobs DESC
LIMIT 10;
```
Step one aggregates and step two attaches the names, which is easier to read than one large query.

### Step 3: Correlated subquery
```sql
SELECT job_title_short, job_title, salary_year_avg
FROM job_postings_fact AS j
WHERE salary_year_avg > (
    SELECT AVG(salary_year_avg)
    FROM job_postings_fact
    WHERE job_title_short = j.job_title_short   -- refers to the outer row
)
LIMIT 20;
```
For each job, this compares its salary with the average for **its own role**.

## 📸 Result
![Subqueries and CTEs](../screenshots/05_subqueries_ctes.png)

## ✍️ Try it yourself
1. Using a CTE, find the number of skills each remote Data Analyst job requires, then compute the average across those jobs.
2. List the companies that have **more than 100** postings, using a subquery in `FROM`.

<details><summary>Show solutions</summary>

```sql
-- 1
WITH skills_per_job AS (
    SELECT j.job_id, COUNT(sj.skill_id) AS n_skills
    FROM job_postings_fact AS j
    JOIN skills_job_dim AS sj ON j.job_id = sj.job_id
    WHERE j.job_title_short = 'Data Analyst'
      AND j.job_work_from_home = TRUE
    GROUP BY j.job_id
)
SELECT ROUND(AVG(n_skills), 2) AS avg_skills_per_job
FROM skills_per_job;

-- 2
SELECT c.name, t.total_jobs
FROM (
    SELECT company_id, COUNT(*) AS total_jobs
    FROM job_postings_fact
    GROUP BY company_id
) AS t
JOIN company_dim AS c ON c.company_id = t.company_id
WHERE t.total_jobs > 100
ORDER BY t.total_jobs DESC;
```
</details>

📄 Full code: [`sql/05_subqueries_ctes.sql`](../sql/05_subqueries_ctes.sql)
