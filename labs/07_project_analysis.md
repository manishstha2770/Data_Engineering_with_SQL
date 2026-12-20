# Lab 7 · Capstone Project: Best Skills for Data Analysts

⬅️ [Lab 6: Window Functions](06_window_functions.md) · 🏠 [Back to README](../README.md)

## 🎯 Goal
Use everything from Labs 1–6 to answer a real career question:

> **Which skills should a Data Analyst learn to land the best-paying, most in-demand jobs?**

The project is split into 5 questions, each building on the one before.

---

## Q1 · What are the top-paying remote Data Analyst jobs?
**Skills used:** `WHERE`, `LEFT JOIN`, `ORDER BY`, `LIMIT`
```sql
SELECT j.job_id, j.job_title, c.name AS company, j.salary_year_avg, j.job_posted_date
FROM job_postings_fact AS j
LEFT JOIN company_dim AS c ON j.company_id = c.company_id
WHERE j.job_title_short = 'Data Analyst'
  AND j.job_location = 'Anywhere'
  AND j.salary_year_avg IS NOT NULL
ORDER BY j.salary_year_avg DESC
LIMIT 10;
```
`LEFT JOIN` keeps a job even if its company is missing from `company_dim`.

![Q1](../screenshots/07_q1_top_paying_jobs.png)

**📝 Insight:** _Write what you observed, e.g. the salary range and which companies appear._

---

## Q2 · What skills do those top-paying jobs require?
**Skills used:** CTE, multi-table `JOIN`
```sql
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
```
The CTE reuses the Q1 logic and then attaches the skills through the bridge table.

![Q2](../screenshots/07_q2_top_paying_skills.png)

**📝 Insight:** _Which skills keep showing up?_

---

## Q3 · Which skills are most in demand?
**Skills used:** `JOIN`, `GROUP BY`, `COUNT`
```sql
SELECT s.skills, COUNT(*) AS demand_count
FROM job_postings_fact AS j
JOIN skills_job_dim AS sj ON j.job_id = sj.job_id
JOIN skills_dim     AS s  ON sj.skill_id = s.skill_id
WHERE j.job_title_short = 'Data Analyst'
GROUP BY s.skills
ORDER BY demand_count DESC
LIMIT 5;
```

![Q3](../screenshots/07_q3_in_demand_skills.png)

**📝 Insight:** _List the top 5 skills._

---

## Q4 · Which skills pay the most on average?
**Skills used:** `AVG`, `GROUP BY`
```sql
SELECT s.skills, ROUND(AVG(j.salary_year_avg), 0) AS avg_salary
FROM job_postings_fact AS j
JOIN skills_job_dim AS sj ON j.job_id = sj.job_id
JOIN skills_dim     AS s  ON sj.skill_id = s.skill_id
WHERE j.job_title_short = 'Data Analyst'
  AND j.salary_year_avg IS NOT NULL
GROUP BY s.skills
ORDER BY avg_salary DESC
LIMIT 25;
```
⚠️ Niche skills that appear in only a few postings can show very high averages. Q5 fixes that.

![Q4](../screenshots/07_q4_skill_salary.png)

**📝 Insight:** _Are the top-paying skills common or niche?_

---

## Q5 · Which skills are both in high demand and well paid?
**Skills used:** `GROUP BY`, `HAVING`, sorting on several columns
```sql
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
```
`HAVING COUNT(*) > 10` removes the rare skills, so the results reflect real market demand.

![Q5](../screenshots/07_q5_optimal_skills.png)

**📝 Insight:** _These are the skills to learn first._

---

## 🏁 Conclusion
_Summarize your findings in 3–5 bullets, e.g.:_
- SQL is the foundation: it is the most requested skill.
- Python and a BI tool (Tableau/Power BI) add the most value on top of SQL.
- Cloud and big-data skills command the highest salaries.

## 🚀 Extend the project
- Repeat the analysis for **Data Scientist** or **Data Engineer**.
- Compare the skills in remote and on-site jobs.
- Use `DATE_TRUNC` to track how demand for a skill changes month by month.

📄 Full code: [`sql/07_project_analysis.sql`](../sql/07_project_analysis.sql)
