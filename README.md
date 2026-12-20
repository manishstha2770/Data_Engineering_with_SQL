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
- [Project](#-project-best-skills-for-data-analysts)
- [SQL Cheat Sheet](#-sql-cheat-sheet)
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

3. Follow the tutorials in [`labs/`](labs/), starting with [Lab 0](labs/00_setup.md), or run the raw files in [`sql/`](sql/).

> You can also use the DuckDB CLI: `duckdb "md:"` and then run the same `ATTACH` statement.

---

## 📁 Repository Structure

```
SQL-complete-lab/
├── README.md
├── LICENSE
├── docs/
│   └── schema.md               # Table and column reference
├── labs/                       # 📘 Step-by-step tutorials (start here)
│   ├── 00_setup.md … 07_project_analysis.md
├── sql/                        # Runnable .sql files for each lab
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

Work through the labs **in order**. Each one is a full tutorial with objectives, concept explanations, step-by-step queries, a result screenshot, and **practice exercises with hidden solutions**.

| # | Lab | What you'll learn | Level |
|---|---|---|---|
| 0 | [Setup & Exploring](labs/00_setup.md) | `ATTACH`, `SHOW TABLES`, `DESCRIBE`, star schema | 🟢 Beginner |
| 1 | [SQL Basics](labs/01_basics.md) | `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`, `ILIKE`, `BETWEEN` | 🟢 Beginner |
| 2 | [Aggregations](labs/02_aggregations.md) | `COUNT`, `AVG`, `GROUP BY`, `HAVING` | 🟢 Beginner |
| 3 | [Joins](labs/03_joins.md) | `INNER` / `LEFT JOIN`, bridge tables, anti-joins | 🟡 Intermediate |
| 4 | [Dates & CASE](labs/04_dates_and_case.md) | `DATE_TRUNC`, `EXTRACT`, `CASE WHEN` | 🟡 Intermediate |
| 5 | [Subqueries & CTEs](labs/05_subqueries_ctes.md) | Nested queries, `WITH`, correlated subqueries | 🟡 Intermediate |
| 6 | [Window Functions](labs/06_window_functions.md) | `RANK`, `ROW_NUMBER`, `QUALIFY`, `LAG`, running totals | 🔴 Advanced |
| 7 | [Capstone Project](labs/07_project_analysis.md) | Putting it all together | 🔴 Advanced |

> 💡 **How to use each lab:** read the concepts, run the queries in MotherDuck, then try the exercises before opening the solutions.

---

## 🎯 Project: Best Skills for Data Analysts

The capstone ([Lab 7](labs/07_project_analysis.md)) answers 5 questions:

1. What are the top-paying remote Data Analyst jobs?
2. What skills do those top-paying jobs require?
3. Which skills are most in demand?
4. Which skills pay the most on average?
5. Which skills are both in high demand and well paid?

![Optimal skills](screenshots/07_q5_optimal_skills.png)

---

## 📝 SQL Cheat Sheet

```sql
-- Order the clauses are written in
SELECT    col, AGG(col)         -- what to show
FROM      table AS t            -- where the data lives
JOIN      other AS o ON ...     -- combine tables
WHERE     condition             -- filter rows
GROUP BY  col                   -- one row per group
HAVING    AGG(col) > x          -- filter groups
QUALIFY   window_fn() = 1       -- filter window results (DuckDB)
ORDER BY  col DESC              -- sort
LIMIT     n;                    -- cap the rows
```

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
