-- =====================================================================
-- 06 · Window functions — RANK, ROW_NUMBER, running totals
-- =====================================================================

-- Top 3 highest-paying jobs per role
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

-- DuckDB shortcut with QUALIFY
SELECT job_title_short, job_title, salary_year_avg
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
QUALIFY ROW_NUMBER() OVER (PARTITION BY job_title_short ORDER BY salary_year_avg DESC) = 1;

-- Running total of postings by month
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
