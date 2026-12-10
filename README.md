# 🛠️ SQL Data Engineering Projects

🔗 **Portfolio Context:** Part of my end-to-end SQL and Data Engineering portfolio. View my other SQL projects and course notes here: [SQL Full Course - From Zero to Hero](https://github.com/Youssef-Hany1/SQL-Course)

---

## 📖 Project Overview
This repository contains two hands-on data engineering projects built with **DuckDB** and **SQL** using real-world data engineer job posting data. Together, they cover the full analytical engineering workflow—from querying a star schema warehouse for job market insights to building a production-style ETL pipeline that ingests raw CSVs from Google Cloud Storage into a normalized data warehouse and specialized analytical data marts.

---

## 📂 Repository Structure

```text
SQL_Data_Engineering_Projects/
├── Projects/
│   ├── 01_EDA/                         # Project 1: Exploratory Data Analysis
│   │   ├── 01_top_demanded_skills.sql  # Demand analysis with multi-table joins
│   │   ├── 02_top_paying_skills.sql    # Salary analysis with aggregations
│   │   ├── 03_optimal_skills.sql       # Combined demand/salary optimization
│   │   └── README.md                   # Detailed Project 1 documentation
│   └── 02_WH_Mart_Build/               # Project 2: Data Warehouse & Mart ETL Pipeline
│       ├── 01_create_tables_dw.sql     # Star schema DDL
│       ├── 02_load_schema_dw.sql       # GCS data extraction & loading
│       ├── 03_create_flat_mart.sql     # Denormalized flat mart
│       ├── 04_create_skills_mart.sql   # Time-series skills demand mart
│       ├── 05_create_priority_mart.sql # Priority roles mart
│       ├── 06_update_priority_mart.sql # Incremental upsert update (MERGE)
│       ├── 07_create_company_mart.sql  # Company hiring trends mart
│       ├── build_dw_marts.sql          # Master SQL orchestration script
│       └── README.md                   # Detailed Project 2 documentation
├── Resources/
│   └── images/                         # Architecture & schema diagrams
└── README.md                           # You are here
```

---

## 🚀 Projects

### 1. [01_EDA/](Projects/01_EDA/) — Exploratory Data Analysis w/ SQL: Job Market Analytics
![EDA Project Overview](Resources/images/1_1_Project1_EDA.png)

SQL-driven analysis of data engineer job market trends across a Star Schema data warehouse (`job_postings_fact`, `company_dim`, `skills_dim`, and `skills_job_dim`).

#### Key Deliverables
- [`01_top_demanded_skills.sql`](Projects/01_EDA/01_top_demanded_skills.sql) – Identifies the 10 most in-demand skills for remote data engineer roles using multi-table joins.
- [`02_top_paying_skills.sql`](Projects/01_EDA/02_top_paying_skills.sql) – Analyzes the 25 highest-paying skills with median salary and demand metrics.
- [`03_optimal_skills.sql`](Projects/01_EDA/03_optimal_skills.sql) – Computes an optimal skill score combining log-transformed demand (`LN()`) with median salary.

#### Key Insights
- **Core Languages:** SQL and Python dominate demand, each appearing in ~29,000 job postings.
- **Cloud & Infrastructure:** AWS and Azure are core requirements, while Kubernetes, Docker, and Terraform command premium salaries.
- **Big Data:** Apache Spark balances strong market demand with competitive compensation.

---

### 2. [02_WH_Mart_Build/](Projects/02_WH_Mart_Build/) — Data Warehouse & Mart Build: Production ETL Pipeline
![Data Pipeline Architecture](Resources/images/1_2_Project2_Data_Pipeline.png)

An end-to-end ETL pipeline that extracts raw CSV files from Google Cloud Storage via DuckDB's `httpfs` extension, loads them into a normalized Star Schema data warehouse, and builds four specialized analytical data marts orchestrated by [`build_dw_marts.sql`](Projects/02_WH_Mart_Build/build_dw_marts.sql).

#### Pipeline Layers & Data Marts
- **Data Warehouse (`01`–`02`):** Normalized Star Schema (`job_postings_fact`, `company_dim`, `skills_dim`, `skills_job_dim`) serving as the single source of truth.
- **Flat Mart (`03`):** Denormalized table joining all dimensions for fast ad-hoc queries.
- **Skills Mart (`04`):** Time-series skill demand mart (`skill_id + month_start_date + job_title_short`) built with additive measures for safe re-aggregation.
- **Priority Mart (`05`–`06`):** Tracks priority roles and job snapshots with production-ready incremental updates using `MERGE INTO` (INSERT, UPDATE, DELETE in a single statement).
- **Company Mart (`07`):** Tracks company hiring trends by role, location, and month using bridge tables (`bridge_company_location`, `bridge_job_title`) and CTE-generated surrogate keys.

---

## 💻 Tech Stack & Concepts
- **Database Engine:** DuckDB (OLAP engine with GCS integration via `httpfs`)
- **Language:** SQL (DDL, DML, `MERGE`, CTEs, Analytical & Window Functions)
- **Cloud Storage:** Google Cloud Storage (source CSV files)
- **Data Modeling:** Star Schema (Fact, Dimension, and Bridge tables), Granularity Design, Additive Measures, Surrogate Keys
- **Production Practices:** Idempotent scripts (`DROP TABLE IF EXISTS`), Incremental Upserts (`MERGE`), Master Script Orchestration, Data Quality Validation
- **Tools:** VS Code, DuckDB CLI, Git/GitHub

---

## 👨‍🏫 Acknowledgments
Developed as part of the [Data Engineer Bootcamp (27+ Hour Course) — SQL for Data Engineering](https://youtu.be/ol9_NnC9-cc?si=YwDOJQqFAqVRJgwo) YouTube course by **Luke Barousse**.

---

## 🤝 Connect

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge)](https://www.linkedin.com/in/youssefhany1/)

---

## 🌟 About Me
Hi, I'm **Youssef Ayad**. I engineer scalable Medallion pipelines and enterprise data warehouses. Today, I focus on full-stack data engineering: transforming raw infrastructure into clean, actionable insights through optimized SQL—layer by layer.
