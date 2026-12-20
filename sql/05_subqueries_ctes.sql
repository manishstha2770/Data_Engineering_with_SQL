-- =====================================================================
-- 05 · Subqueries & CTEs
-- =====================================================================

-- Companies offering jobs with no degree requirement (subquery)
SELECT name
FROM company_dim
WHERE company_id IN (
    SELECT company_id
    FROM job_postings_fact
    WHERE job_no_degree_mention = TRUE
)
LIMIT 20;

-- Companies with the most postings (CTE)
WITH company_job_count AS (
    SELECT company_id, COUNT(*) AS total_jobs
    FROM job_postings_fact
    GROUP BY company_id
)
SELECT c.name, cjc.total_jobs
FROM company_dim AS c
JOIN company_job_count AS cjc ON c.company_id = cjc.company_id
ORDER BY cjc.total_jobs DESC
LIMIT 10;

-- Jobs paying above their role's average
SELECT job_title_short, job_title, salary_year_avg
FROM job_postings_fact AS j
WHERE salary_year_avg > (
    SELECT AVG(salary_year_avg)
    FROM job_postings_fact
    WHERE job_title_short = j.job_title_short
)
LIMIT 20;
