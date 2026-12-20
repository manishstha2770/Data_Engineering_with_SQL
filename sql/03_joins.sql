-- =====================================================================
-- Lab 3 · Joins
-- Tutorial : labs/03_joins.md
-- Concepts : INNER JOIN, LEFT JOIN, table aliases, bridge tables,
--            anti-join (LEFT JOIN + IS NULL)
-- =====================================================================

-- Step 1: Top 10 companies by number of postings
--         INNER JOIN keeps only jobs that have a matching company
SELECT c.name AS company, COUNT(j.job_id) AS postings
FROM job_postings_fact AS j
INNER JOIN company_dim AS c ON j.company_id = c.company_id
GROUP BY c.name
ORDER BY postings DESC
LIMIT 10;

-- Step 2: List the skills for each job (fact → bridge → skills dimension)
--         A job with 5 skills appears in 5 rows
SELECT j.job_id, j.job_title, s.skills, s.type
FROM job_postings_fact AS j
INNER JOIN skills_job_dim AS sj ON j.job_id = sj.job_id
INNER JOIN skills_dim     AS s  ON sj.skill_id = s.skill_id
LIMIT 20;

-- Step 3: Count the jobs that list no skills (anti-join)
--         LEFT JOIN keeps every job; IS NULL keeps those with no match
SELECT COUNT(*) AS jobs_without_skills
FROM job_postings_fact AS j
LEFT JOIN skills_job_dim AS sj ON j.job_id = sj.job_id
WHERE sj.job_id IS NULL;

-- ---------------------------------------------------------------------
-- ✍️ Exercises: solutions
-- ---------------------------------------------------------------------

-- Ex 1: The 10 skills that appear in the most postings
SELECT s.skills, COUNT(*) AS jobs
FROM skills_job_dim AS sj
JOIN skills_dim AS s ON sj.skill_id = s.skill_id
GROUP BY s.skills
ORDER BY jobs DESC
LIMIT 10;

-- Ex 2: Top 10 companies by number of remote jobs
SELECT c.name, COUNT(*) AS remote_jobs
FROM job_postings_fact AS j
JOIN company_dim AS c ON j.company_id = c.company_id
WHERE j.job_work_from_home = TRUE
GROUP BY c.name
ORDER BY remote_jobs DESC
LIMIT 10;

-- Ex 3: How many skills of each type exist
SELECT type, COUNT(*) AS skill_count
FROM skills_dim
GROUP BY type
ORDER BY skill_count DESC;
