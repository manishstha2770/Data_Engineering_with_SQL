-- =====================================================================
-- 04 · Dates & CASE — date functions, bucketing
-- =====================================================================

-- Postings per month
SELECT
    DATE_TRUNC('month', job_posted_date) AS month,
    COUNT(*) AS postings
FROM job_postings_fact
GROUP BY month
ORDER BY month;

-- Salary bands with CASE
SELECT
    CASE
        WHEN salary_year_avg <  60000 THEN 'Low'
        WHEN salary_year_avg < 120000 THEN 'Mid'
        ELSE 'High'
    END AS salary_band,
    COUNT(*) AS postings
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
GROUP BY salary_band
ORDER BY postings DESC;

-- Location category
SELECT
    CASE
        WHEN job_location = 'Anywhere'       THEN 'Remote'
        WHEN job_location ILIKE '%New York%' THEN 'Local (NY)'
        ELSE 'Onsite'
    END AS location_category,
    COUNT(*) AS postings
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
GROUP BY location_category;
