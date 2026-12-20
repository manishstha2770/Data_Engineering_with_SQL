-- =====================================================================
-- Lab 5 · Subqueries & CTEs
-- Tutorial : labs/05_subqueries_ctes.md
-- Concepts : subquery in WHERE / FROM, CTE (WITH … AS), correlated subquery
-- =====================================================================

-- Step 1: Companies with at least one job that doesn't require a degree
--         The inner query returns a list of company_ids for IN to check
SELECT name
FROM company_dim
WHERE company_id IN (
    SELECT company_id
    FROM job_postings_fact
    WHERE job_no_degree_mention = TRUE
)
LIMIT 20;

-- Step 2: Top 10 companies by postings, using a CTE
--         The CTE counts the jobs first; the main query then adds the company names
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

-- Step 3: Jobs paying more than the average for their own role
--         Correlated subquery: it uses j.job_title_short from the outer row
SELECT job_title_short, job_title, salary_year_avg
FROM job_postings_fact AS j
WHERE salary_year_avg > (
    SELECT AVG(salary_year_avg)
    FROM job_postings_fact
    WHERE job_title_short = j.job_title_short
)
LIMIT 20;

-- ---------------------------------------------------------------------
-- ✍️ Exercises: solutions
-- ---------------------------------------------------------------------

-- Ex 1: Average number of skills per remote Data Analyst job
WITH skills_per_job AS (
    SELECT j.job_id, COUNT(sj.skill_id) AS n_skills
    FROM job_postings_fact AS j
    JOIN skills_job_dim AS sj ON j.job_id = sj.job_id
    WHERE j.job_title_short = 'Data Analyst'
      AND j.job_work_from_home = TRUE
    GROUP BY j.job_id
)
SELECT ROUND(AVG(n_skills), 2) AS avg_skills_per_job
FROM skills_per_job;

-- Ex 2: Companies with more than 100 postings (subquery in FROM)
SELECT c.name, t.total_jobs
FROM (
    SELECT company_id, COUNT(*) AS total_jobs
    FROM job_postings_fact
    GROUP BY company_id
) AS t
JOIN company_dim AS c ON c.company_id = t.company_id
WHERE t.total_jobs > 100
ORDER BY t.total_jobs DESC;
