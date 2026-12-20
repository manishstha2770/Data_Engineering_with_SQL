# 🦆 SQL Complete Lab — Data Jobs Analysis with MotherDuck

![SQL](https://img.shields.io/badge/SQL-DuckDB-FFF000?logo=duckdb&logoColor=black)
![MotherDuck](https://img.shields.io/badge/Cloud-MotherDuck-6FC2FF)
![License](https://img.shields.io/badge/License-MIT-green)

Hands-on SQL labs, from basic `SELECT` statements to window functions, run on a real-world **data jobs** dataset hosted on [MotherDuck](https://motherduck.com) (cloud DuckDB). The final project answers one question: **which skills should a Data Analyst learn to get the most in-demand, best-paid jobs?**

---

## 📑 Table of Contents
- [Dataset](#-dataset)
- [Getting Started](#-getting-started)
- [Repository Structure](#-repository-structure)
- [Labs](#-labs)
- [Project: Data Analyst Skills](#-project-best-skills-for-data-analysts)
- [Key Takeaways](#-key-takeaways)
- [Tools Used](#-tools-used)

---

## 📊 Dataset

The labs use the public **`data_jobs`** share on MotherDuck: job postings with salaries, companies and required skills.

| Table | Description |
|---|---|
| `job_postings_fact` | One row per job posting (title, location, salary, date, remote flag, …) |
| `company_dim` | Companies that posted jobs |
| `skills_dim` | Skills catalog (e.g. SQL, Python, Tableau) |
| `skills_job_dim` | Bridge table linking jobs to their skills |

Full column list: [`docs/schema.md`](docs/schema.md)

---

## 🚀 Getting Started

1. Create a free account at [motherduck.com](https://motherduck.com).
2. Open a new notebook and attach the shared database:

```sql
ATTACH 'md:_share/data_jobs/87603155-cdc7-4c80-85ad-3a6b0d760d93';
USE data_jobs;
SHOW TABLES;
```

3. Run the files in [`sql/`](sql/) in order.

> You can also use the DuckDB CLI: `duckdb "md:"` and then run the same `ATTACH` statement.

---

## 📁 Repository Structure

```
SQL-complete-lab/
├── README.md
├── LICENSE
├── docs/
│   └── schema.md               # Table and column reference
├── sql/
│   ├── 00_setup.sql            # Attach DB, explore tables
│   ├── 01_basics.sql           # SELECT, WHERE, ORDER BY, LIMIT
│   ├── 02_aggregations.sql     # COUNT, AVG, GROUP BY, HAVING
│   ├── 03_joins.sql            # INNER / LEFT joins across tables
│   ├── 04_dates_and_case.sql   # Date functions, CASE expressions
│   ├── 05_subqueries_ctes.sql  # Subqueries and CTEs
│   ├── 06_window_functions.sql # RANK, ROW_NUMBER, QUALIFY, running totals
│   └── 07_project_analysis.sql # Final project queries
└── screenshots/                # Query results from MotherDuck
```

---

## 🧪 Labs

### Lab 0: Setup
Attach the shared database, list the tables, and count rows in each.
📄 [`sql/00_setup.sql`](sql/00_setup.sql)

![Setup](screenshots/00_setup.png)

### Lab 1: Basics
Filtering, sorting, `DISTINCT`, `ILIKE` pattern matching and `BETWEEN`.
📄 [`sql/01_basics.sql`](sql/01_basics.sql)

![Basics](screenshots/01_basics.png)

### Lab 2: Aggregations
Postings and salary statistics per role, plus `HAVING` filters on groups.
📄 [`sql/02_aggregations.sql`](sql/02_aggregations.sql)

![Aggregations](screenshots/02_aggregations.png)

### Lab 3: Joins
Joining the fact table to companies and skills through the bridge table.
📄 [`sql/03_joins.sql`](sql/03_joins.sql)

![Joins](screenshots/03_joins.png)

### Lab 4: Dates & CASE
Monthly posting trends with `DATE_TRUNC`, and salary and location buckets with `CASE`.
📄 [`sql/04_dates_and_case.sql`](sql/04_dates_and_case.sql)

![Dates and CASE](screenshots/04_dates_and_case.png)

### Lab 5: Subqueries & CTEs
Nested queries, correlated subqueries and `WITH` clauses for readable logic.
📄 [`sql/05_subqueries_ctes.sql`](sql/05_subqueries_ctes.sql)

![Subqueries and CTEs](screenshots/05_subqueries_ctes.png)

### Lab 6: Window Functions
Top-N per group with `RANK()`, DuckDB's `QUALIFY`, and running totals.
📄 [`sql/06_window_functions.sql`](sql/06_window_functions.sql)

![Window Functions](screenshots/06_window_functions.png)

---

## 🎯 Project: Best Skills for Data Analysts

📄 [`sql/07_project_analysis.sql`](sql/07_project_analysis.sql)

| # | Question | Screenshot |
|---|---|---|
| 1 | What are the top-paying remote Data Analyst jobs? | ![Q1](screenshots/07_q1_top_paying_jobs.png) |
| 2 | What skills do those top-paying jobs require? | ![Q2](screenshots/07_q2_top_paying_skills.png) |
| 3 | Which skills are most in demand? | ![Q3](screenshots/07_q3_in_demand_skills.png) |
| 4 | Which skills pay the most on average? | ![Q4](screenshots/07_q4_skill_salary.png) |
| 5 | Which skills are both in high demand and well paid? | ![Q5](screenshots/07_q5_optimal_skills.png) |

### Findings
<!-- Fill these in from your own query results -->
- **Top-paying jobs:** _…_
- **Most in-demand skills:** _…_
- **Highest-paying skills:** _…_
- **Best skills to learn:** _…_

---

## 💡 Key Takeaways
- How to work with a **star schema** (fact table, dimensions and a bridge table)
- Writing multi-table **joins** to connect jobs, companies and skills
- Using **aggregations**, **CTEs** and **window functions** for analysis
- DuckDB-specific features such as `QUALIFY` and `ILIKE`
- Running SQL in the cloud with **MotherDuck** shared databases

---

## 🛠 Tools Used
- **[MotherDuck](https://motherduck.com)**: serverless cloud DuckDB
- **[DuckDB](https://duckdb.org)**: SQL engine
- **VS Code**: editing the SQL files
- **Git & GitHub**: version control

---

## 👤 Author
**Manish Shrestha**
GitHub: [@manishstha2770](https://github.com/manishstha2770)

## 📄 License
This project is licensed under the MIT License. See [LICENSE](LICENSE).
