# Lab 1 · SQL Basics

⬅️ [Lab 0: Setup](00_setup.md) · ➡️ [Lab 2: Aggregations](02_aggregations.md)

## 🎯 Objectives
- Retrieve columns with `SELECT`
- Filter rows with `WHERE`, `AND`, `OR`, `ILIKE` and `BETWEEN`
- Sort with `ORDER BY` and limit results with `LIMIT`

## 🧠 Concepts
SQL clauses are **written** in this order:
```
SELECT → FROM → WHERE → ORDER BY → LIMIT
```
but the database **executes** them in this order:
```
FROM → WHERE → SELECT → ORDER BY → LIMIT
```
That is why you can't use a `SELECT` alias inside `WHERE`.

## 🪜 Step-by-step

### Step 1: Preview the data
```sql
SELECT * FROM job_postings_fact LIMIT 10;
```
> 💡 Always add `LIMIT` when exploring a large table.

### Step 2: Find the unique values
```sql
SELECT DISTINCT job_title_short
FROM job_postings_fact
ORDER BY job_title_short;
```
`DISTINCT` removes duplicate rows, which is useful for seeing which categories exist.

### Step 3: Filter on several conditions
```sql
SELECT job_id, job_title, job_location, salary_year_avg
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
  AND job_work_from_home = TRUE
  AND salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC
LIMIT 10;
```
- Text values go in **single quotes**.
- Use `IS NOT NULL`, never `!= NULL`, because comparing anything with NULL with `=` or `!=` gives NULL instead of TRUE or FALSE.
- `DESC` puts the highest salaries first.

### Step 4: Pattern matching and ranges
```sql
SELECT job_title, salary_year_avg
FROM job_postings_fact
WHERE job_title ILIKE '%senior%'
  AND salary_year_avg BETWEEN 100000 AND 200000
LIMIT 20;
```
| Operator | Meaning |
|---|---|
| `LIKE '%x%'` | contains "x" (case-sensitive) |
| `ILIKE '%x%'` | contains "x" (case-insensitive, DuckDB/Postgres) |
| `BETWEEN a AND b` | `>= a AND <= b` (both ends included) |
| `IN ('a','b')` | matches any value in the list |

## 📸 Result
![Basics](../screenshots/01_basics.png)

## ✍️ Try it yourself
1. List the 5 highest-paying **Data Scientist** jobs located in the United States (`job_country`).
2. Find jobs whose title contains "engineer" and that don't mention a degree.
3. Show the jobs posted via LinkedIn (`job_via`), with the newest first.

<details><summary>Show solutions</summary>

```sql
-- 1
SELECT job_title, salary_year_avg
FROM job_postings_fact
WHERE job_title_short = 'Data Scientist'
  AND job_country = 'United States'
  AND salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC
LIMIT 5;

-- 2
SELECT job_title, job_location
FROM job_postings_fact
WHERE job_title ILIKE '%engineer%'
  AND job_no_degree_mention = TRUE
LIMIT 20;

-- 3
SELECT job_title, job_posted_date
FROM job_postings_fact
WHERE job_via ILIKE '%linkedin%'
ORDER BY job_posted_date DESC
LIMIT 20;
```
</details>

📄 Full code: [`sql/01_basics.sql`](../sql/01_basics.sql)
