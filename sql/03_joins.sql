-- =====================================================================
-- 03 · Joins — INNER, LEFT, multi-table
-- =====================================================================

-- Companies with the most postings
SELECT c.name AS company, COUNT(j.job_id) AS postings
FROM job_postings_fact AS j
INNER JOIN company_dim AS c ON j.company_id = c.company_id
GROUP BY c.name
ORDER BY postings DESC
LIMIT 10;

-- Skills attached to each job (fact -> bridge -> dimension)
SELECT j.job_id, j.job_title, s.skills, s.type
FROM job_postings_fact AS j
INNER JOIN skills_job_dim AS sj ON j.job_id = sj.job_id
INNER JOIN skills_dim     AS s  ON sj.skill_id = s.skill_id
LIMIT 20;

-- Jobs with no listed skills (LEFT JOIN + IS NULL)
SELECT COUNT(*) AS jobs_without_skills
FROM job_postings_fact AS j
LEFT JOIN skills_job_dim AS sj ON j.job_id = sj.job_id
WHERE sj.job_id IS NULL;
