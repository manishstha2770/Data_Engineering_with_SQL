-- =====================================================================
-- 02 · Aggregations — COUNT, AVG, MIN, MAX, GROUP BY, HAVING
-- =====================================================================

-- Postings and average salary per role
SELECT
    job_title_short,
    COUNT(*)                         AS total_postings,
    ROUND(AVG(salary_year_avg), 0)   AS avg_salary,
    MIN(salary_year_avg)             AS min_salary,
    MAX(salary_year_avg)             AS max_salary
FROM job_postings_fact
GROUP BY job_title_short
ORDER BY total_postings DESC;

-- Countries with more than 1,000 Data Analyst postings
SELECT job_country, COUNT(*) AS postings
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
GROUP BY job_country
HAVING COUNT(*) > 1000
ORDER BY postings DESC;

-- Remote vs on-site share
SELECT
    job_work_from_home,
    COUNT(*) AS postings,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct
FROM job_postings_fact
GROUP BY job_work_from_home;
