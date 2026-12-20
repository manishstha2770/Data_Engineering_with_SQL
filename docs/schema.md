# Database Schema — `data_jobs`

Star schema: one fact table of job postings, a company dimension, and a skills dimension linked through a bridge table.

```
company_dim (1) ──< job_postings_fact (1) ──< skills_job_dim >── (1) skills_dim
```

| Table | Description | Key columns |
|---|---|---|
| `job_postings_fact` | One row per job posting | `job_id` (PK), `company_id` (FK), `job_title_short`, `job_title`, `job_location`, `job_via`, `job_schedule_type`, `job_work_from_home`, `search_location`, `job_posted_date`, `job_no_degree_mention`, `job_health_insurance`, `job_country`, `salary_rate`, `salary_year_avg`, `salary_hour_avg` |
| `company_dim` | Companies that posted jobs | `company_id` (PK), `name`, `link`, `link_google`, `thumbnail` |
| `skills_dim` | Skills catalog | `skill_id` (PK), `skills`, `type` |
| `skills_job_dim` | Bridge: which skills each job requires | `job_id` (FK), `skill_id` (FK) |

> Run `DESCRIBE <table>;` (see `sql/00_setup.sql`) to confirm exact column types.
