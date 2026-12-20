-- =====================================================================
-- Lab 2 · Aggregations
-- Tutorial : labs/02_aggregations.md
-- Concepts : COUNT, AVG, MIN, MAX, ROUND, GROUP BY, HAVING
--            WHERE filters rows before grouping; HAVING filters groups after
-- =====================================================================

-- Step 1: Number of postings and salary statistics for each job role
SELECT
    job_title_short,
    COUNT(*)                         AS total_postings,  -- counts every row
    ROUND(AVG(salary_year_avg), 0)   AS avg_salary,      -- AVG skips NULLs
    MIN(salary_year_avg)             AS min_salary,
    MAX(salary_year_avg)             AS max_salary
FROM job_postings_fact
GROUP BY job_title_short
ORDER BY total_postings DESC;

-- Step 2: Countries with more than 1,000 Data Analyst postings
SELECT job_country, COUNT(*) AS postings
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'   -- row filter (before grouping)
GROUP BY job_country
HAVING COUNT(*) > 1000                   -- group filter (after grouping)
ORDER BY postings DESC;

-- Step 3: Share of remote vs on-site postings
--         SUM(COUNT(*)) OVER () = grand total across all groups
SELECT
    job_work_from_home,
    COUNT(*) AS postings,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct
FROM job_postings_fact
GROUP BY job_work_from_home;

-- ---------------------------------------------------------------------
-- ✍️ Exercises: solutions
-- ---------------------------------------------------------------------

-- Ex 1: Which schedule type (full-time, part-time, …) has the most postings?
SELECT job_schedule_type, COUNT(*) AS postings
FROM job_postings_fact
GROUP BY job_schedule_type
ORDER BY postings DESC;

-- Ex 2: Average hourly salary per role (only roles that have one)
SELECT job_title_short, ROUND(AVG(salary_hour_avg), 2) AS avg_hourly
FROM job_postings_fact
WHERE salary_hour_avg IS NOT NULL
GROUP BY job_title_short
ORDER BY avg_hourly DESC;

-- Ex 3: Countries where the average Data Analyst salary is above $100k
SELECT job_country, ROUND(AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
GROUP BY job_country
HAVING AVG(salary_year_avg) > 100000
ORDER BY avg_salary DESC;
