-- =====================================================================
-- 00 · Setup — connect to the shared Data Jobs database in MotherDuck
-- =====================================================================
ATTACH 'md:_share/data_jobs/87603155-cdc7-4c80-85ad-3a6b0d760d93';
USE data_jobs;

-- Explore what's available
SHOW TABLES;
DESCRIBE job_postings_fact;
DESCRIBE company_dim;
DESCRIBE skills_dim;
DESCRIBE skills_job_dim;

-- Row counts per table
SELECT 'job_postings_fact' AS table_name, COUNT(*) AS rows FROM job_postings_fact
UNION ALL SELECT 'company_dim',    COUNT(*) FROM company_dim
UNION ALL SELECT 'skills_dim',     COUNT(*) FROM skills_dim
UNION ALL SELECT 'skills_job_dim', COUNT(*) FROM skills_job_dim;
