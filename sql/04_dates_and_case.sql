-- =====================================================================
-- Lab 4 · Dates & CASE Expressions
-- Tutorial : labs/04_dates_and_case.md
-- Concepts : DATE_TRUNC, EXTRACT, DAYNAME, CASE WHEN … THEN … ELSE … END
-- =====================================================================

-- Step 1: Monthly posting trend
--         DATE_TRUNC('month', …) rolls every date back to the 1st of its month
SELECT
    DATE_TRUNC('month', job_posted_date) AS month,
    COUNT(*) AS postings
FROM job_postings_fact
GROUP BY month
ORDER BY month;

-- Step 2: Group salaries into Low / Mid / High bands
--         CASE checks the conditions top to bottom and returns the first match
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

-- Step 3: Sort Data Analyst jobs into Remote / Local (NY) / Onsite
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

-- ---------------------------------------------------------------------
-- ✍️ Exercises: solutions
-- ---------------------------------------------------------------------

-- Ex 1: Which day of the week gets the most postings?
SELECT DAYNAME(job_posted_date) AS weekday, COUNT(*) AS postings
FROM job_postings_fact
GROUP BY weekday
ORDER BY postings DESC;

-- Ex 2: Data Analyst postings per quarter
SELECT EXTRACT(quarter FROM job_posted_date) AS quarter, COUNT(*) AS postings
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
GROUP BY quarter
ORDER BY quarter;

-- Ex 3: Postings with and without health insurance
SELECT
    CASE WHEN job_health_insurance THEN 'Has insurance' ELSE 'No insurance' END AS insurance,
    COUNT(*) AS postings
FROM job_postings_fact
GROUP BY insurance;
