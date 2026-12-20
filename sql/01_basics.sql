-- =====================================================================
-- Lab 1 · SQL Basics
-- Tutorial : labs/01_basics.md
-- Concepts : SELECT, DISTINCT, WHERE, AND, IS NOT NULL, ILIKE, BETWEEN,
--            ORDER BY, LIMIT
-- =====================================================================

-- Step 1: Preview the first 10 job postings (always LIMIT when exploring)
SELECT * FROM job_postings_fact LIMIT 10;

-- Step 2: List each job role once, in alphabetical order
SELECT DISTINCT job_title_short
FROM job_postings_fact
ORDER BY job_title_short;

-- Step 3: Top 10 highest-paying remote Data Analyst jobs
--         (IS NOT NULL drops postings that have no salary)
SELECT job_id, job_title, job_location, salary_year_avg
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
  AND job_work_from_home = TRUE
  AND salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC
LIMIT 10;

-- Step 4: "Senior" jobs paying $100k–$200k
--         ILIKE = case-insensitive match; BETWEEN includes both ends
SELECT job_title, salary_year_avg
FROM job_postings_fact
WHERE job_title ILIKE '%senior%'
  AND salary_year_avg BETWEEN 100000 AND 200000
LIMIT 20;

-- ---------------------------------------------------------------------
-- ✍️ Exercises: solutions
-- ---------------------------------------------------------------------

-- Ex 1: Top 5 highest-paying Data Scientist jobs in the United States
SELECT job_title, salary_year_avg
FROM job_postings_fact
WHERE job_title_short = 'Data Scientist'
  AND job_country = 'United States'
  AND salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC
LIMIT 5;

-- Ex 2: "Engineer" jobs that don't mention a degree
SELECT job_title, job_location
FROM job_postings_fact
WHERE job_title ILIKE '%engineer%'
  AND job_no_degree_mention = TRUE
LIMIT 20;

-- Ex 3: Jobs posted via LinkedIn, newest first
SELECT job_title, job_posted_date
FROM job_postings_fact
WHERE job_via ILIKE '%linkedin%'
ORDER BY job_posted_date DESC
LIMIT 20;
