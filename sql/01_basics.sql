-- =====================================================================
-- 01 · Basics — SELECT, WHERE, ORDER BY, LIMIT, DISTINCT
-- =====================================================================

-- Preview job postings
SELECT * FROM job_postings_fact LIMIT 10;

-- Distinct job titles
SELECT DISTINCT job_title_short
FROM job_postings_fact
ORDER BY job_title_short;

-- Remote Data Analyst jobs with a yearly salary
SELECT job_id, job_title, job_location, salary_year_avg
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
  AND job_work_from_home = TRUE
  AND salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC
LIMIT 10;

-- Pattern matching and ranges
SELECT job_title, salary_year_avg
FROM job_postings_fact
WHERE job_title ILIKE '%senior%'
  AND salary_year_avg BETWEEN 100000 AND 200000
LIMIT 20;
