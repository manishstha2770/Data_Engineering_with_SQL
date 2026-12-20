# Lab 0 · Setup & Exploring the Database

⬅️ [Back to README](../README.md) · ➡️ [Lab 1: Basics](01_basics.md)

## 🎯 Objectives
- Connect to a shared MotherDuck database
- List tables and inspect their columns
- Understand the **star schema** used in every lab

## 🧠 Concepts
| Command | What it does |
|---|---|
| `ATTACH` | Connects an external database (here, a MotherDuck share) to your session |
| `USE` | Sets the default database so you can write `job_postings_fact` instead of `data_jobs.main.job_postings_fact` |
| `SHOW TABLES` | Lists the tables in the current database |
| `DESCRIBE` | Shows each column's name and data type |

## 🪜 Step-by-step

### Step 1: Attach the shared database
```sql
ATTACH 'md:_share/data_jobs/87603155-cdc7-4c80-85ad-3a6b0d760d93';
USE data_jobs;
```
Shares are **read-only**: you can query them but not modify them.

### Step 2: List the tables
```sql
SHOW TABLES;
```
You should see 4 tables: `company_dim`, `job_postings_fact`, `skills_dim`, `skills_job_dim`.

### Step 3: Inspect the columns
```sql
DESCRIBE job_postings_fact;
```
Note the important columns: `job_title_short`, `job_location`, `job_work_from_home`, `salary_year_avg` and `job_posted_date`.

### Step 4: Count the rows in each table
```sql
SELECT 'job_postings_fact' AS table_name, COUNT(*) AS rows FROM job_postings_fact
UNION ALL SELECT 'company_dim',    COUNT(*) FROM company_dim
UNION ALL SELECT 'skills_dim',     COUNT(*) FROM skills_dim
UNION ALL SELECT 'skills_job_dim', COUNT(*) FROM skills_job_dim;
```
`UNION ALL` stacks the results of several queries into one table.

## 🗺 How the tables connect
```
company_dim ──< job_postings_fact ──< skills_job_dim >── skills_dim
 (company_id)      (job_id)            (job_id, skill_id)   (skill_id)
```
- **Fact table** (`job_postings_fact`): the events you measure (job postings)
- **Dimension tables** (`company_dim`, `skills_dim`): descriptive details
- **Bridge table** (`skills_job_dim`): resolves the many-to-many link (one job has many skills, and one skill appears in many jobs)

## 📸 Result
![Setup](../screenshots/00_setup.png)

## ✍️ Try it yourself
1. Run `DESCRIBE` on `skills_dim`. What values can the `type` column take?
2. Preview 5 rows from `company_dim`.

<details><summary>Show solutions</summary>

```sql
-- 1
SELECT DISTINCT type FROM skills_dim;
-- 2
SELECT * FROM company_dim LIMIT 5;
```
</details>

📄 Full code: [`sql/00_setup.sql`](../sql/00_setup.sql)
