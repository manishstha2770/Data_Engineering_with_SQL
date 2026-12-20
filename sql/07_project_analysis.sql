-- =====================================================================
-- Lab 7 · Capstone Project: Best Skills for Data Analysts
-- Tutorial : labs/07_project_analysis.md
-- Question : Which skills lead to the best-paying, most in-demand
--            Data Analyst jobs?
-- =====================================================================

-- Q1: Top 10 highest-paying remote Data Analyst jobs
--     LEFT JOIN keeps a job even if its company is missing
SELECT j.job_id, j.job_title, c.name AS company, j.salary_year_avg, j.job_posted_date
FROM job_postings_fact AS j
LEFT JOIN company_dim AS c ON j.company_id = c.company_id
WHERE j.job_title_short = 'Data Analyst'
  AND j.job_location = 'Anywhere'          -- 'Anywhere' = remote
  AND j.salary_year_avg IS NOT NULL
ORDER BY j.salary_year_avg DESC
LIMIT 10;

-- Q2: Skills required by those top 10 jobs
--     The CTE reuses the Q1 logic, then the skills are joined through the bridge table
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

-- Q3: Top 5 most in-demand skills for Data Analysts (by number of postings)
SELECT s.skills, COUNT(*) AS demand_count
FROM job_postings_fact AS j
JOIN skills_job_dim AS sj ON j.job_id = sj.job_id
JOIN skills_dim     AS s  ON sj.skill_id = s.skill_id
WHERE j.job_title_short = 'Data Analyst'
GROUP BY s.skills
ORDER BY demand_count DESC
LIMIT 5;

-- Q4: Top 25 skills by average salary
--     Caution: niche skills that appear in only a few postings can have inflated averages
SELECT s.skills, ROUND(AVG(j.salary_year_avg), 0) AS avg_salary
FROM job_postings_fact AS j
JOIN skills_job_dim AS sj ON j.job_id = sj.job_id
JOIN skills_dim     AS s  ON sj.skill_id = s.skill_id
WHERE j.job_title_short = 'Data Analyst'
  AND j.salary_year_avg IS NOT NULL
GROUP BY s.skills
ORDER BY avg_salary DESC
LIMIT 25;

-- Q5: Optimal skills, both well paid and in demand
--     HAVING COUNT(*) > 10 removes rare skills so the averages are reliable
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
