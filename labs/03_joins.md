# Lab 3 · Joins

⬅️ [Lab 2: Aggregations](02_aggregations.md) · ➡️ [Lab 4: Dates & CASE](04_dates_and_case.md)

## 🎯 Objectives
- Combine tables with `INNER JOIN` and `LEFT JOIN`
- Join through a **bridge table** (many-to-many)
- Find rows that are missing from another table

## 🧠 Concepts
| Join | Returns |
|---|---|
| `INNER JOIN` | Only rows that match in **both** tables |
| `LEFT JOIN` | **All** rows from the left table, plus matches (NULL where there is no match) |
| `RIGHT JOIN` | The mirror of LEFT |
| `FULL OUTER JOIN` | All rows from both sides |

Use **table aliases** (`j`, `c`, `s`) to keep queries short and to make clear which table each column comes from.

## 🪜 Step-by-step

### Step 1: Join jobs to companies
```sql
SELECT c.name AS company, COUNT(j.job_id) AS postings
FROM job_postings_fact AS j
INNER JOIN company_dim AS c ON j.company_id = c.company_id
GROUP BY c.name
ORDER BY postings DESC
LIMIT 10;
```

### Step 2: Join three tables (fact → bridge → dimension)
```sql
SELECT j.job_id, j.job_title, s.skills, s.type
FROM job_postings_fact AS j
INNER JOIN skills_job_dim AS sj ON j.job_id = sj.job_id
INNER JOIN skills_dim     AS s  ON sj.skill_id = s.skill_id
LIMIT 20;
```
A job with 5 skills now appears in **5 rows**, one per skill. Keep this row multiplication in mind when you count.

### Step 3: Find jobs with no skills listed (anti-join)
```sql
SELECT COUNT(*) AS jobs_without_skills
FROM job_postings_fact AS j
LEFT JOIN skills_job_dim AS sj ON j.job_id = sj.job_id
WHERE sj.job_id IS NULL;
```
A `LEFT JOIN` followed by `IS NULL` keeps only the left-side rows that have **no match**.

## 📸 Result
![Joins](../screenshots/03_joins.png)

## ✍️ Try it yourself
1. Which 10 skills appear in the most job postings overall?
2. For each company, how many **remote** jobs does it post? Show the top 10.
3. Count how many skills of each `type` exist in `skills_dim`.

<details><summary>Show solutions</summary>

```sql
-- 1
SELECT s.skills, COUNT(*) AS jobs
FROM skills_job_dim AS sj
JOIN skills_dim AS s ON sj.skill_id = s.skill_id
GROUP BY s.skills
ORDER BY jobs DESC
LIMIT 10;

-- 2
SELECT c.name, COUNT(*) AS remote_jobs
FROM job_postings_fact AS j
JOIN company_dim AS c ON j.company_id = c.company_id
WHERE j.job_work_from_home = TRUE
GROUP BY c.name
ORDER BY remote_jobs DESC
LIMIT 10;

-- 3
SELECT type, COUNT(*) AS skill_count
FROM skills_dim
GROUP BY type
ORDER BY skill_count DESC;
```
</details>

📄 Full code: [`sql/03_joins.sql`](../sql/03_joins.sql)
