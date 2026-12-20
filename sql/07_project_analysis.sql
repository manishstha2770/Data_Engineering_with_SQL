-- =====================================================================
-- 07 · Project — What are the best skills to learn as a Data Analyst?
-- =====================================================================

-- Q1. Top 10 highest-paying remote Data Analyst jobs
SELECT j.job_id, j.job_title, c.name AS company, j.salary_year_avg, j.job_posted_date
FROM job_postings_fact AS j
LEFT JOIN company_dim AS c ON j.company_id = c.company_id
WHERE j.job_title_short = 'Data Analyst'
  AND j.job_location = 'Anywhere'
  AND j.salary_year_avg IS NOT NULL
ORDER BY j.salary_year_avg DESC
LIMIT 10;

-- Q2. Skills required for those top-paying jobs
WITH top_paying_jobs AS (
    SELECT job_id, job_title, salary_year_avg
    FROM job_postings_fact
    WHERE job_title_short = 'Data Analyst'
      AND job_location = 'Anywhere'
      AND salary_year_avg IS NOT NULL
    ORDER BY salary_year_avg DESC
    LIMIT 10
)
SELECT t.*, s.skills
FROM top_paying_jobs AS t
JOIN skills_job_dim AS sj ON t.job_id = sj.job_id
JOIN skills_dim     AS s  ON sj.skill_id = s.skill_id
ORDER BY t.salary_year_avg DESC;

-- Q3. Most in-demand skills for Data Analysts
SELECT s.skills, COUNT(*) AS demand_count
FROM job_postings_fact AS j
JOIN skills_job_dim AS sj ON j.job_id = sj.job_id
JOIN skills_dim     AS s  ON sj.skill_id = s.skill_id
WHERE j.job_title_short = 'Data Analyst'
GROUP BY s.skills
ORDER BY demand_count DESC
LIMIT 5;

-- Q4. Highest-paying skills (average salary)
SELECT s.skills, ROUND(AVG(j.salary_year_avg), 0) AS avg_salary
FROM job_postings_fact AS j
JOIN skills_job_dim AS sj ON j.job_id = sj.job_id
JOIN skills_dim     AS s  ON sj.skill_id = s.skill_id
WHERE j.job_title_short = 'Data Analyst'
  AND j.salary_year_avg IS NOT NULL
GROUP BY s.skills
ORDER BY avg_salary DESC
LIMIT 25;

-- Q5. Optimal skills — high demand AND high pay
SELECT
    s.skills,
    COUNT(*)                         AS demand_count,
    ROUND(AVG(j.salary_year_avg), 0) AS avg_salary
FROM job_postings_fact AS j
JOIN skills_job_dim AS sj ON j.job_id = sj.job_id
JOIN skills_dim     AS s  ON sj.skill_id = s.skill_id
WHERE j.job_title_short = 'Data Analyst'
  AND j.salary_year_avg IS NOT NULL
GROUP BY s.skills
HAVING COUNT(*) > 10
ORDER BY avg_salary DESC, demand_count DESC
LIMIT 25;
