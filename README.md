# 🦆 SQL for Data Analytics:

![SQL](https://img.shields.io/badge/SQL-DuckDB-FFF000?logo=duckdb&logoColor=black)
![MotherDuck](https://img.shields.io/badge/Cloud-MotherDuck-6FC2FF)
![Level](https://img.shields.io/badge/Level-Beginner-brightgreen)

My notes and practice queries from learning SQL on a real-world **data job postings** dataset (`data_jobs`), run in **DuckDB / MotherDuck**.

Each section explains one concept and gives a working example query you can run yourself.

---


## 🛠️ Tools Used
- **[DuckDB](https://duckdb.org) / [MotherDuck](https://motherduck.com)**: SQL engine and database
- **VS Code**: editor
- **Git & GitHub**: version control

---

## 📊 Dataset

Main table: **`job_postings_fact`**

| Column | Description |
|---|---|
| `job_id` | Unique ID for each posting |
| `job_title_short` | Job category (e.g. Data Engineer) |
| `job_title` | Full title as posted |
| `job_location` | City/state or `'Anywhere'` |
| `job_via` | Posting platform |
| `job_schedule_type` | Full-time, Contractor, etc. |
| `job_work_from_home` | `TRUE` / `FALSE` |
| `job_country` | Country |
| `salary_year_avg` | Average yearly salary |
| `salary_hour_avg` | Average hourly salary |

---

## 📑 Table of Contents
1. [Database Setup](#1-database-setup)
2. [SELECT & DISTINCT](#2-select--distinct)
3. [WHERE & NULL Checks](#3-where--null-checks)
4. [ORDER BY & LIMIT](#4-order-by--limit)
5. [SQL Query Order](#5-sql-query-order)
6. [Comparison Operators](#6-comparison-operators)
7. [Logical Operators (AND, OR, NOT)](#7-logical-operators-and-or-not)
8. [BETWEEN & IN](#8-between--in)
9. [LIKE & Wildcards](#9-like--wildcards)
10. [Aliases (AS)](#10-aliases-as)
11. [Arithmetic Operators](#11-arithmetic-operators)
12. [Aggregate Functions](#12-aggregate-functions)
13. [GROUP BY](#13-group-by)
14. [HAVING](#14-having)
15. [Running SQL in VS Code](#15-running-sql-in-vs-code)
16. [Data Modeling (Fact & Dimension Tables)](#16-data-modeling-fact--dimension-tables)
17. [JOINs](#17-joins)
18. [Practice Problems](#18-practice-problems)

---

## 1. Database Setup

Attach the shared dataset in MotherDuck, then explore it:

```sql
ATTACH 'md:_share/data_jobs/87603155-cdc7-4c80-85ad-3a6b0d760d93';
USE data_jobs;

SHOW DATABASES;

-- Fully qualified table name: database.schema.table
SELECT
    data_jobs.main.job_postings_fact.job_id,
    data_jobs.main.job_postings_fact.job_location
FROM data_jobs.main.job_postings_fact
LIMIT 10;
```

---

## 2. SELECT & DISTINCT

`DISTINCT` returns only unique values and removes duplicates.

```sql
-- All rows (duplicates included)
SELECT job_title_short, job_title
FROM job_postings_fact;

-- Unique job categories only
SELECT DISTINCT job_title_short
FROM job_postings_fact;
```

---

## 3. WHERE & NULL Checks

`WHERE` filters rows based on a condition.

```sql
SELECT job_title_short, job_title
FROM job_postings_fact
WHERE job_title_short = 'Data Engineer';
```

Use `IS NULL` / `IS NOT NULL` to check for missing values. You **can't** use `= NULL`.

```sql
SELECT job_title_short, job_title, salary_year_avg
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL;
```

---

## 4. ORDER BY & LIMIT

`ORDER BY` sorts results. `ASC` (ascending) is the default and `DESC` is descending.

```sql
-- Highest salaries first
SELECT job_title_short, job_location, job_via, salary_year_avg
FROM job_postings_fact
ORDER BY salary_year_avg DESC;
```

`LIMIT` restricts how many rows are returned.

```sql
-- Top 10 highest-paying Data Engineer jobs
SELECT job_title_short, job_location, job_via, salary_year_avg
FROM job_postings_fact
WHERE job_title_short = 'Data Engineer'
ORDER BY salary_year_avg DESC
LIMIT 10;
```

---

## 5. SQL Query Order

Clauses must be **written** in this order:

```sql
SELECT   column1, column2, ...
FROM     table_name
WHERE    condition
GROUP BY column
HAVING   condition
ORDER BY column1 [ASC | DESC]
LIMIT    number;
```

SQL **runs** the clauses in a different order:

```
FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY → LIMIT
```

That's why aggregates can't go in `WHERE`.

---

## 6. Comparison Operators

| Operator | Meaning |
|---|---|
| `=` | Equal to |
| `!=` or `<>` | Not equal to |
| `>` / `<` | Greater / less than |
| `>=` / `<=` | Greater / less than or equal to |

```sql
-- Equal to
SELECT job_id, job_title_short, job_location, job_schedule_type
FROM job_postings_fact
WHERE job_schedule_type = 'Contractor';

-- Not equal to
SELECT job_id, job_title_short, job_location, job_schedule_type
FROM job_postings_fact
WHERE job_schedule_type <> 'Contractor';

-- Greater than or equal to
SELECT job_id, job_title_short, salary_year_avg
FROM job_postings_fact
WHERE salary_year_avg >= 100000;

-- Boolean columns
SELECT job_id, job_title_short, job_work_from_home
FROM job_postings_fact
WHERE job_work_from_home = TRUE;
```

---

## 7. Logical Operators (AND, OR, NOT)

| Operator | Returns rows where... |
|---|---|
| `AND` | **all** conditions are true |
| `OR` | **at least one** condition is true |
| `NOT` | the condition is **false** |

```sql
-- AND: remote Data Engineer jobs
SELECT job_id, job_title_short, job_location, salary_year_avg
FROM job_postings_fact
WHERE job_title_short = 'Data Engineer'
  AND job_work_from_home = TRUE;

-- AND: 'Anywhere' location but NOT flagged as work-from-home
SELECT job_id, job_title_short, job_location
FROM job_postings_fact
WHERE job_location = 'Anywhere'
  AND job_work_from_home = FALSE;

-- OR: either job title
SELECT job_id, job_title_short, job_location, salary_year_avg
FROM job_postings_fact
WHERE job_title_short = 'Data Engineer'
   OR job_title_short = 'Senior Data Engineer';

-- NOT: on-site jobs only
SELECT job_id, job_title_short, job_work_from_home
FROM job_postings_fact
WHERE NOT job_work_from_home = TRUE;

-- NOT with grouped conditions
SELECT job_id, job_title_short, job_location
FROM job_postings_fact
WHERE NOT (job_location = 'Anywhere' AND job_work_from_home = FALSE);
```

> ⚠️ `AND` runs before `OR`. Always use parentheses when you mix them.

---

## 8. BETWEEN & IN

`BETWEEN` is **inclusive**, so it includes both end values.

```sql
SELECT job_id, job_title_short, salary_year_avg
FROM job_postings_fact
WHERE salary_year_avg BETWEEN 100000 AND 200000;

-- Same result with comparison operators
-- (DuckDB allows underscores in numbers for readability)
SELECT job_id, job_title_short, salary_year_avg
FROM job_postings_fact
WHERE salary_year_avg >= 100_000 AND salary_year_avg <= 200_000;
```

`IN` matches any value in a list. It's a shortcut for several `OR`s.

```sql
SELECT job_id, job_title_short, job_location, salary_year_avg
FROM job_postings_fact
WHERE job_title_short IN ('Data Analyst', 'Data Engineer', 'Senior Data Engineer');
```

---

## 9. LIKE & Wildcards

`LIKE` is used for pattern matching in text.

| Wildcard | Matches |
|---|---|
| `%` | Zero or more characters |
| `_` | Exactly one character |

```sql
-- Exact match (same as =)
SELECT job_id, job_title, job_location
FROM job_postings_fact
WHERE job_location LIKE 'Columbus, OH';

-- _ : 'Columbus, ' followed by any 2-character state code
SELECT job_id, job_title, job_location
FROM job_postings_fact
WHERE job_location LIKE 'Columbus, __';

-- % : 'Data Analyst' anywhere in the title
SELECT job_id, job_title, job_location
FROM job_postings_fact
WHERE job_title LIKE '%Data Analyst%';
```

> 💡 `LIKE` is **case-sensitive** in DuckDB. Use `ILIKE` for a case-insensitive match. `IN` can't do pattern matching, so use `LIKE` with `%` instead.

---

## 10. Aliases (AS)

`AS` renames a column (or table) in the output.

```sql
SELECT
    job_id          AS id,
    job_title       AS job_title_original,
    job_title_short AS job_category,
    job_location,
    job_via         AS job_posting_site
FROM job_postings_fact
WHERE job_title LIKE '%Data Analyst%';
```

---

## 11. Arithmetic Operators

| Operator | Operation |
|---|---|
| `+` | Addition |
| `-` | Subtraction |
| `*` | Multiplication |
| `/` | Division |
| `%` | Modulus (remainder) |

```sql
-- Addition & subtraction: hourly range of ±$5
SELECT
    job_id,
    job_title_short,
    salary_hour_avg - 5 AS salary_hour_min,
    salary_hour_avg,
    salary_hour_avg + 5 AS salary_hour_max
FROM job_postings_fact
WHERE salary_hour_avg IS NOT NULL;

-- Multiplication: range of -20% / +20%
SELECT
    job_id,
    job_title_short,
    salary_hour_avg * 0.8 AS salary_hour_min,
    salary_hour_avg,
    salary_hour_avg * 1.2 AS salary_hour_max
FROM job_postings_fact
WHERE salary_hour_avg IS NOT NULL;

-- Division: yearly salary to hourly (52 weeks × 40 hours)
SELECT
    job_id,
    job_title_short,
    salary_hour_avg,
    salary_year_avg / (52 * 40) AS hourly_from_yearly
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL;

-- Modulus: salaries that are an exact multiple of 1,000
SELECT
    job_id,
    job_title_short,
    salary_year_avg,
    salary_year_avg % 1000 AS remainder
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
  AND salary_year_avg % 1000 = 0;
```

---

## 12. Aggregate Functions

Aggregates take many rows and return **one value**. All of them ignore `NULL`s **except `COUNT(*)`**.

| Function | Returns |
|---|---|
| `COUNT(*)` | Number of rows |
| `COUNT(column)` | Number of non-NULL values |
| `COUNT(DISTINCT column)` | Number of unique non-NULL values |
| `SUM()` | Total |
| `AVG()` | Average |
| `MIN()` / `MAX()` | Smallest / largest value |
| `MEDIAN()` | Middle value |

```sql
-- All Data Engineer postings
SELECT COUNT(*)
FROM job_postings_fact
WHERE job_title_short = 'Data Engineer';

-- Only Data Engineer postings that list a salary
SELECT COUNT(salary_year_avg)
FROM job_postings_fact
WHERE job_title_short = 'Data Engineer';

-- How many unique job categories?
SELECT COUNT(DISTINCT job_title_short)
FROM job_postings_fact;

-- SUM / COUNT gives the same result as AVG
SELECT
    SUM(salary_year_avg) / COUNT(salary_year_avg) AS manual_avg,
    AVG(salary_year_avg)                          AS avg_salary
FROM job_postings_fact;
```

> 💡 `SELECT DISTINCT job_title_short` **lists** the unique values. `COUNT(DISTINCT job_title_short)` **counts** them.

---

## 13. GROUP BY

`GROUP BY` groups rows that share a value into summary rows, for example "average salary per job title".

```sql
-- Salary stats per country and job title
SELECT
    job_country,
    job_title_short,
    MIN(salary_year_avg) AS min_salary,
    AVG(salary_year_avg) AS avg_salary,
    MAX(salary_year_avg) AS max_salary
FROM job_postings_fact
GROUP BY job_country, job_title_short
ORDER BY avg_salary DESC;

-- Average vs median salary per job title
SELECT
    job_title_short,
    AVG(salary_year_avg)    AS avg_salary,
    MEDIAN(salary_year_avg) AS med_salary,
    MAX(salary_year_avg)    AS max_salary
FROM job_postings_fact
GROUP BY job_title_short
ORDER BY avg_salary DESC;
```

> 💡 Every column in `SELECT` must either be in `GROUP BY` or be inside an aggregate function.

---

## 14. HAVING

`HAVING` filters **groups** after aggregation. You need it because aggregate functions can't go in `WHERE`.

| `WHERE` | `HAVING` |
|---|---|
| Filters rows | Filters groups |
| Runs before `GROUP BY` | Runs after `GROUP BY` |
| No aggregates | Aggregates allowed |

```sql
SELECT
    job_title_short,
    AVG(salary_year_avg)    AS avg_salary,
    MEDIAN(salary_year_avg) AS med_salary,
    MAX(salary_year_avg)    AS max_salary
FROM job_postings_fact
GROUP BY job_title_short
HAVING MEDIAN(salary_year_avg) > 100_000
ORDER BY avg_salary DESC;

-- DuckDB also lets you use the column alias in HAVING
SELECT
    job_title_short,
    AVG(salary_year_avg)    AS avg_salary,
    MEDIAN(salary_year_avg) AS med_salary
FROM job_postings_fact
GROUP BY job_title_short
HAVING med_salary > 100_000
ORDER BY avg_salary DESC;
```

> ⚠️ Using an alias in `HAVING` works in DuckDB but not in every database (PostgreSQL doesn't allow it, for example).

---

## 15. Running SQL in VS Code

You can run DuckDB queries straight from VS Code instead of the MotherDuck UI. A one-line query is enough to check that the connection works:

```sql
SELECT 42 AS answer;
```

---

## 16. Data Modeling (Fact & Dimension Tables)

The `data_jobs` database uses a **star schema**:

| Table type | What it holds | Examples |
|---|---|---|
| **Fact** table | Events or measurements (one row per job posting) | `job_postings_fact` |
| **Dimension** table | Descriptive details that facts point to | `company_dim`, `skills_dim` |
| **Bridge** table | Links many-to-many relationships | `skills_job_dim` (jobs ↔ skills) |

Fact tables connect to dimension tables through **keys**, for example `job_postings_fact.company_id` → `company_dim.company_id`.

```sql
-- See every table in the database
SELECT *
FROM information_schema.tables;

-- Peek at the dimension tables
SELECT *
FROM company_dim
LIMIT 10;

SELECT *
FROM skills_dim
LIMIT 5;

-- Look up specific companies
SELECT *
FROM company_dim
WHERE name IN ('Facebook', 'Meta');
```

---

## 17. JOINs

A `JOIN` combines rows from two tables using a matching column. Table aliases (`jpf`, `cd`) keep the query short.

| JOIN type | Returns |
|---|---|
| `LEFT JOIN` | All rows from the **left** table, plus matches from the right (`NULL` if no match) |
| `RIGHT JOIN` | All rows from the **right** table, plus matches from the left |
| `INNER JOIN` | Only rows that match in **both** tables |
| `FULL OUTER JOIN` | **All** rows from both tables, matched where possible |

```sql
-- LEFT JOIN: every job posting, with its company name if there is one
SELECT
    jpf.job_id,
    jpf.job_title_short,
    cd.company_id,
    cd.name AS company_name,
    jpf.job_location
FROM data_jobs.job_postings_fact AS jpf
LEFT JOIN data_jobs.company_dim AS cd
    ON jpf.company_id = cd.company_id
LIMIT 10;

-- RIGHT JOIN: every company, even ones with no postings
SELECT
    jpf.job_id,
    jpf.job_title_short,
    cd.company_id,
    cd.name AS company_name,
    jpf.job_location
FROM data_jobs.job_postings_fact AS jpf
RIGHT JOIN data_jobs.company_dim AS cd
    ON jpf.company_id = cd.company_id;

-- INNER JOIN: only postings that match a company
SELECT
    jpf.job_id,
    jpf.job_title_short,
    cd.company_id,
    cd.name AS company_name,
    jpf.job_location
FROM data_jobs.job_postings_fact AS jpf
INNER JOIN data_jobs.company_dim AS cd
    ON jpf.company_id = cd.company_id;

-- FULL OUTER JOIN: check data completeness between the two tables
SELECT
    jpf.job_id,
    jpf.job_title_short,
    cd.company_id,
    cd.name AS company_name,
    jpf.job_location
FROM data_jobs.job_postings_fact AS jpf
FULL OUTER JOIN data_jobs.company_dim AS cd
    ON jpf.company_id = cd.company_id;
```

> 💡 Compare `COUNT(*)` on the fact table with the row count of a `LEFT JOIN`. If the join returns more rows, the join key isn't unique in the right table.

Next up: the skills tables, which need a join through the `skills_job_dim` bridge table.

```sql
SELECT * FROM data_jobs.skills_job_dim LIMIT 10;
SELECT * FROM data_jobs.skills_dim LIMIT 10;
```

---

## 18. Practice Problems

### Problem 1: Filtered job search

**Requirements:**
- Get job details for **Data Engineer** or **Data Analyst** positions
- Data Engineer: salary **$75K – $100K**
- Data Analyst: salary **$100K – $125K** (higher, because of extra DE skills)
- Location must be **Bentonville, AR**, **San Diego, CA**, or **remote**

```sql
SELECT
    job_id,
    job_title_short,
    job_location,
    job_via,
    salary_year_avg
FROM job_postings_fact
WHERE (
        (job_title_short = 'Data Engineer' AND salary_year_avg BETWEEN 75000 AND 100000)
     OR (job_title_short = 'Data Analyst'  AND salary_year_avg BETWEEN 100000 AND 125000)
      )
  AND (
        job_location IN ('Bentonville, AR', 'San Diego, CA')
     OR job_work_from_home = TRUE
      )
ORDER BY salary_year_avg DESC;
```

### Problem 2: Non-senior engineering roles

**Requirements:**
- Job titles containing **'Data'** or **'Software'**
- Title must also contain **'Engineer'**
- Exclude titles containing **'Senior'** or **'Sr'**
- Return job ID, title, location, and platform with clear column names

```sql
SELECT
    job_id       AS id,
    job_title,
    job_title_short,
    job_location AS location,
    job_via      AS platform
FROM job_postings_fact
WHERE (job_title LIKE '%Data%' OR job_title LIKE '%Software%')
  AND job_title LIKE '%Engineer%'
  AND NOT (job_title LIKE '%Senior%' OR job_title LIKE '%Sr%');
```

**🧠 Lessons learned:**
- `LIKE 'Data'` without `%` only matches the exact text "Data". Wrap it in `%` to match it anywhere in the title.
- Writing `AND NOT a OR b` without parentheses gives the wrong result, because SQL reads it as `(... AND NOT a) OR b`. Wrap the excluded conditions: `AND NOT (a OR b)`.

---

## ▶️ How to Run
1. Install [DuckDB](https://duckdb.org) or sign in to [MotherDuck](https://motherduck.com).
2. Attach the `data_jobs` database (see [Database Setup](#1-database-setup)).
3. Open [`sql/01_sql_basics.sql`](sql/01_sql_basics.sql) in VS Code or a MotherDuck notebook and run the queries one at a time.

## 💡 Key Takeaways
- Clauses are written in one order and run in another
- Use `IS NULL`, not `= NULL`
- Use parentheses whenever you mix `AND` / `OR`
- Use `WHERE` to filter rows and `HAVING` to filter groups
- Aggregates ignore `NULL`s, except `COUNT(*)`
- Fact tables hold events and dimension tables describe them; JOINs connect the two
- Pick the JOIN type by which unmatched rows you want to keep

---

## 👤 Author
**Manish Shrestha**: [@manishstha2770](https://github.com/manishstha2770)
