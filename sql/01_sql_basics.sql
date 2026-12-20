-- =====================================================================
-- SQL for Data Analytics: Learning Notes
-- All practice queries from README.md, in one runnable file.
-- Run them one at a time in DuckDB / MotherDuck.
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1. Database Setup
-- ---------------------------------------------------------------------

ATTACH 'md:_share/data_jobs/87603155-cdc7-4c80-85ad-3a6b0d760d93';
USE data_jobs;

SHOW DATABASES;

-- Fully qualified table name: database.schema.table
SELECT
    data_jobs.main.job_postings_fact.job_id,
    data_jobs.main.job_postings_fact.job_location
FROM data_jobs.main.job_postings_fact
LIMIT 10;

-- ---------------------------------------------------------------------
-- 2. SELECT & DISTINCT
-- ---------------------------------------------------------------------

-- All rows (duplicates included)
SELECT job_title_short, job_title
FROM job_postings_fact;

-- Unique job categories only
SELECT DISTINCT job_title_short
FROM job_postings_fact;

-- ---------------------------------------------------------------------
-- 3. WHERE & NULL Checks
-- ---------------------------------------------------------------------

SELECT job_title_short, job_title
FROM job_postings_fact
WHERE job_title_short = 'Data Engineer';

SELECT job_title_short, job_title, salary_year_avg
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL;

-- ---------------------------------------------------------------------
-- 4. ORDER BY & LIMIT
-- ---------------------------------------------------------------------

-- Highest salaries first
SELECT job_title_short, job_location, job_via, salary_year_avg
FROM job_postings_fact
ORDER BY salary_year_avg DESC;

-- Top 10 highest-paying Data Engineer jobs
SELECT job_title_short, job_location, job_via, salary_year_avg
FROM job_postings_fact
WHERE job_title_short = 'Data Engineer'
ORDER BY salary_year_avg DESC
LIMIT 10;

-- ---------------------------------------------------------------------
-- 6. Comparison Operators
-- ---------------------------------------------------------------------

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

-- ---------------------------------------------------------------------
-- 7. Logical Operators (AND, OR, NOT)
-- ---------------------------------------------------------------------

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

-- ---------------------------------------------------------------------
-- 8. BETWEEN & IN
-- ---------------------------------------------------------------------

SELECT job_id, job_title_short, salary_year_avg
FROM job_postings_fact
WHERE salary_year_avg BETWEEN 100000 AND 200000;

-- Same result with comparison operators
-- (DuckDB allows underscores in numbers for readability)
SELECT job_id, job_title_short, salary_year_avg
FROM job_postings_fact
WHERE salary_year_avg >= 100_000 AND salary_year_avg <= 200_000;

SELECT job_id, job_title_short, job_location, salary_year_avg
FROM job_postings_fact
WHERE job_title_short IN ('Data Analyst', 'Data Engineer', 'Senior Data Engineer');

-- ---------------------------------------------------------------------
-- 9. LIKE & Wildcards
-- ---------------------------------------------------------------------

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

-- ---------------------------------------------------------------------
-- 10. Aliases (AS)
-- ---------------------------------------------------------------------

SELECT
    job_id          AS id,
    job_title       AS job_title_original,
    job_title_short AS job_category,
    job_location,
    job_via         AS job_posting_site
FROM job_postings_fact
WHERE job_title LIKE '%Data Analyst%';

-- ---------------------------------------------------------------------
-- 11. Arithmetic Operators
-- ---------------------------------------------------------------------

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

-- ---------------------------------------------------------------------
-- 12. Aggregate Functions
-- ---------------------------------------------------------------------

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

-- ---------------------------------------------------------------------
-- 13. GROUP BY
-- ---------------------------------------------------------------------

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

-- ---------------------------------------------------------------------
-- 14. HAVING
-- ---------------------------------------------------------------------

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

-- ---------------------------------------------------------------------
-- Problem 1: Filtered job search
-- ---------------------------------------------------------------------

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

-- ---------------------------------------------------------------------
-- Problem 2: Non-senior engineering roles
-- ---------------------------------------------------------------------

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
