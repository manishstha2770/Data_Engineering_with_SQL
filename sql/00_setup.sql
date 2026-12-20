-- =====================================================================
-- Lab 0 · Setup & Exploring the Database
-- Tutorial : labs/00_setup.md
-- Concepts : ATTACH, USE, SHOW TABLES, DESCRIBE, UNION ALL
-- =====================================================================

-- Step 1: Attach the shared MotherDuck database (read-only share)
ATTACH 'md:_share/data_jobs/87603155-cdc7-4c80-85ad-3a6b0d760d93';

-- Make data_jobs the default database so table names can be used directly
USE data_jobs;

-- Step 2: List every table in the database (expect 4)
SHOW TABLES;

-- Step 3: Inspect the column names and data types of each table
DESCRIBE job_postings_fact;   -- fact table: one row per job posting
DESCRIBE company_dim;         -- company details
DESCRIBE skills_dim;          -- skill catalog
DESCRIBE skills_job_dim;      -- bridge table linking jobs to skills

-- Step 4: Count the rows in each table; UNION ALL stacks the results into one table
SELECT 'job_postings_fact' AS table_name, COUNT(*) AS rows FROM job_postings_fact
UNION ALL SELECT 'company_dim',    COUNT(*) FROM company_dim
UNION ALL SELECT 'skills_dim',     COUNT(*) FROM skills_dim
UNION ALL SELECT 'skills_job_dim', COUNT(*) FROM skills_job_dim;

-- ---------------------------------------------------------------------
-- ✍️ Exercises: solutions
-- ---------------------------------------------------------------------

-- Ex 1: What skill categories (type) exist?
SELECT DISTINCT type FROM skills_dim;

-- Ex 2: Preview 5 companies
SELECT * FROM company_dim LIMIT 5;
