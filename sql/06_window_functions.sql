-- =====================================================================
-- Lab 6 · Window Functions
-- Tutorial : labs/06_window_functions.md
-- Concepts : RANK, ROW_NUMBER, PARTITION BY, QUALIFY, LAG, running totals
--            Window functions calculate across rows without collapsing them
-- =====================================================================

-- Step 1: Top 3 highest-paying jobs for each role
--         RANK() restarts at 1 for each job_title_short (PARTITION BY)
--         Window results can't be used in WHERE, so filter in an outer query
SELECT *
FROM (
    SELECT
        job_title_short,
        job_title,
        salary_year_avg,
        RANK() OVER (PARTITION BY job_title_short ORDER BY salary_year_avg DESC) AS rnk
    FROM job_postings_fact
    WHERE salary_year_avg IS NOT NULL
)
WHERE rnk <= 3
ORDER BY job_title_short, rnk;

-- Step 2: The single highest-paying job per role, using DuckDB's QUALIFY
--         QUALIFY filters window results (like HAVING does for aggregates)
SELECT job_title_short, job_title, salary_year_avg
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
QUALIFY ROW_NUMBER() OVER (PARTITION BY job_title_short ORDER BY salary_year_avg DESC) = 1;

-- Step 3: Running total of postings month by month
--         SUM() OVER (ORDER BY month) adds up from the first month to the current one
SELECT
    month,
    postings,
    SUM(postings) OVER (ORDER BY month) AS running_total
FROM (
    SELECT DATE_TRUNC('month', job_posted_date) AS month, COUNT(*) AS postings
    FROM job_postings_fact
    GROUP BY month
)
ORDER BY month;

-- ---------------------------------------------------------------------
-- ✍️ Exercises: solutions
-- ---------------------------------------------------------------------

-- Ex 1: The highest-paying Data Analyst job in each country
SELECT job_country, job_title, salary_year_avg
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst' AND salary_year_avg IS NOT NULL
QUALIFY ROW_NUMBER() OVER (PARTITION BY job_country ORDER BY salary_year_avg DESC) = 1
ORDER BY salary_year_avg DESC;

-- Ex 2: Monthly postings and the change from the previous month
--       LAG() returns the value from the previous row
WITH monthly AS (
    SELECT DATE_TRUNC('month', job_posted_date) AS month, COUNT(*) AS postings
    FROM job_postings_fact
    GROUP BY month
)
SELECT month, postings,
       postings - LAG(postings) OVER (ORDER BY month) AS change
FROM monthly
ORDER BY month;
