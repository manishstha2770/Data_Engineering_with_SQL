/*

SELECT 
  jpf.*,
  cd.*
FROM
   data_jobs.job_postings_fact AS jpf
LEFT JOIN data_jobs.company_dim AS cd
    ON jpf.company_id = cd.company_id
LIMIT 10;



SELECT 
  jpf.job_id,
  jpf.job_title_short,
  cd.company_id,
  cd.name AS company_name,
  jpf.job_location
FROM
   data_jobs.job_postings_fact AS jpf
LEFT JOIN data_jobs.company_dim AS cd
    ON jpf.company_id = cd.company_id
LIMIT 10;


SELECT 
 COUNT(*) 
FROM
   data_jobs.job_postings_fact AS jpf



SELECT 
  jpf.job_id,
  jpf.job_title_short,
  cd.company_id,
  cd.name AS company_name,
  jpf.job_location
FROM
  data_jobs.job_postings_fact AS jpf
LEFT JOIN data_jobs.company_dim AS cd
  ON jpf.company_id = cd.company_id;

--OUTER JOIN

SELECT 
  jpf.job_id,
  jpf.job_title_short,
  cd.company_id,
  cd.name AS company_name,
  jpf.job_location
FROM
  data_jobs.job_postings_fact AS jpf
RIGHT JOIN data_jobs.company_dim AS cd
  ON jpf.company_id = cd.company_id;


-- INNER JOIN

-- return rows when matched between two tables

SELECT 
  jpf.job_id,
  jpf.job_title_short,
  cd.company_id,
  cd.name AS company_name,
  jpf.job_location
FROM
  data_jobs.job_postings_fact AS jpf
INNER JOIN data_jobs.company_dim AS cd
  ON jpf.company_id = cd.company_id;
*/

-- FULL OUTER JOIN

-- checking for data completeness between two tables

SELECT 
  jpf.job_id,
  jpf.job_title_short,
  cd.company_id,
  cd.name AS company_name,
  jpf.job_location
FROM
  data_jobs.job_postings_fact AS jpf
FULL OUTER JOIN data_jobs.company_dim AS cd
  ON jpf.company_id = cd.company_id;


SELECT *
FROM data_jobs.skills_job_dim
LIMIT 10;

SELECT *
FROM data_jobs.skills_dim
LIMIT 10;


