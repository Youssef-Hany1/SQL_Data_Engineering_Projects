-- duckdb md:dw_marts -c ".read build_dw_marts.sql"

-- Step 1: DW - Create star schema tables for the data warehouse
.read 01_create_tables_dw.sql

-- Step 2: DW - Load data from CSV files into the data warehouse schema
.read 02_load_schema_dw.sql

-- Step 3: Mart - Create flat mart table
.read 03_create_flat_mart.sql

-- Step 4: Mart - Create skills demand mart table
.read 04_create_skills_mart.sql

-- Step 5: Mart - Create priority roles mart
.read 05_create_priority_mart.sql

-- Step 6: Mart - Update priority roles mart
.read 06_update_priority_mart.sql

-- Step 7: Mart - Create company mart
.read 07_create_company_mart.sql

/*
############################ OUTPUT ############################

┌─────────────────────────────────────────────┐
│                    info                     │
│                   varchar                   │
├─────────────────────────────────────────────┤
│ Data warehouse tables created successfully. │
└─────────────────────────────────────────────┘
┌─────────────────────────┐
│       table_name        │
│         varchar         │
├─────────────────────────┤
│ company_dim             │
│ job_postings_fact       │
│ skills_dim              │
│ skills_job_dim          │
│ company_dim             │
│ job_postings_fact       │
│ skills_dim              │
│ skills_job_dim          │
│ priority_jobs_snapshot  │
│ priority_jobs_flat_view │
│ agent_usage             │
│ compute_usage           │
│ databases               │
│ database_snapshots      │
│ owned_shares            │
│ query_history           │
│ recent_queries          │
│ roles                   │
│ shared_with_me          │
│ storage_info            │
│ storage_info_history    │
└─────────────────────────┘
┌────────────────────────────────────────────┐
│                    info                    │
│                  varchar                   │
├────────────────────────────────────────────┤
│ Loading data into data warehouse tables... │
└────────────────────────────────────────────┘
┌────────────────────────────────────────┐
│                  info                  │
│                varchar                 │
├────────────────────────────────────────┤
│ Loading data into company_dim table... │
└────────────────────────────────────────┘
┌───────────────────────────────────────┐
│                 info                  │
│                varchar                │
├───────────────────────────────────────┤
│ Loading data into skills_dim table... │
└───────────────────────────────────────┘
┌──────────────────────────────────────────────┐
│                     info                     │
│                   varchar                    │
├──────────────────────────────────────────────┤
│ Loading data into job_postings_fact table... │
└──────────────────────────────────────────────┘
┌───────────────────────────────────────────┐
│                   info                    │
│                  varchar                  │
├───────────────────────────────────────────┤
│ Loading data into skills_job_dim table... │
└───────────────────────────────────────────┘
┌──────────────────────────────────────────────────────┐
│                         info                         │
│                       varchar                        │
├──────────────────────────────────────────────────────┤
│ Data loaded into data warehouse tables successfully. │
└──────────────────────────────────────────────────────┘
┌──────────────────────┬─────────┐
│      table_name      │  count  │
│       varchar        │  int64  │
├──────────────────────┼─────────┤
│ Company Dimension    │  215940 │
│ Skills Dimension     │     262 │
│ Job Postings Fact    │ 1615930 │
│ Skills Job Dimension │ 7193426 │
└──────────────────────┴─────────┘
┌─────────────────────────────────────┐
│                info                 │
│               varchar               │
├─────────────────────────────────────┤
│ Sample data from company_dim table: │
└─────────────────────────────────────┘
┌────────────┬────────────────────────┐
│ company_id │          name          │
│   int32    │        varchar         │
├────────────┼────────────────────────┤
│       4593 │ Metasys Technologies   │
│       4594 │ Guidehouse             │
│       4595 │ Protask                │
│       4596 │ Atria Wealth Solutions │
│       4597 │ ICONMA, LLC            │
└────────────┴────────────────────────┘
┌────────────────────────────────────┐
│                info                │
│              varchar               │
├────────────────────────────────────┤
│ Sample data from skills_dim table: │
└────────────────────────────────────┘
┌──────────┬─────────┬─────────────┐
│ skill_id │ skills  │    type     │
│  int32   │ varchar │   varchar   │
├──────────┼─────────┼─────────────┤
│        0 │ sql     │ programming │
│        1 │ python  │ programming │
│        2 │ r       │ programming │
│        3 │ go      │ programming │
│        4 │ matlab  │ programming │
└──────────┴─────────┴─────────────┘
┌───────────────────────────────────────────┐
│                   info                    │
│                  varchar                  │
├───────────────────────────────────────────┤
│ Sample data from job_postings_fact table: │
└───────────────────────────────────────────┘
┌────────┬────────────┬─────────────────────┬─────────────────────────────┬────────────────┬───┬───────────────┬─────────────┬─────────────────┬─────────────────┐
│ job_id │ company_id │   job_title_short   │          job_title          │  job_location  │ … │  job_country  │ salary_rate │ salary_year_avg │ salary_hour_avg │
│ int32  │   int32    │       varchar       │           varchar           │    varchar     │ … │    varchar    │   varchar   │     double      │     double      │
├────────┼────────────┼─────────────────────┼─────────────────────────────┼────────────────┼───┼───────────────┼─────────────┼─────────────────┼─────────────────┤
│   4593 │       4593 │ Data Analyst        │ Data Analyst                │ New York, NY   │ … │ United States │ NULL        │            NULL │            NULL │
│   4594 │       4594 │ Data Analyst        │ Data Analyst                │ Washington, DC │ … │ United States │ NULL        │            NULL │            NULL │
│   4595 │       4595 │ Data Analyst        │ Data Analyst                │ Fairfax, VA    │ … │ United States │ NULL        │            NULL │            NULL │
│   4596 │       4596 │ Senior Data Analyst │ Senior Data Analyst / Plat… │ Worcester, MA  │ … │ United States │ NULL        │            NULL │            NULL │
│   4597 │       4597 │ Data Analyst        │ Data Analyst                │ Sunnyvale, CA  │ … │ United States │ NULL        │            NULL │            NULL │
└────────┴────────────┴─────────────────────┴─────────────────────────────┴────────────────┴───┴───────────────┴─────────────┴─────────────────┴─────────────────┘                                                16 columns (9 shown)
┌────────────────────────────────────────┐
│                  info                  │
│                varchar                 │
├────────────────────────────────────────┤
│ Sample data from skills_job_dim table: │
└────────────────────────────────────────┘
┌──────────┬────────┐
│ skill_id │ job_id │
│  int32   │ int32  │
├──────────┼────────┤
│        0 │   4593 │
│        0 │   4594 │
│        1 │   4594 │
│        2 │   4594 │
│        0 │   4595 │
└──────────┴────────┘
┌─────────────────────────────┐
│            info             │
│           varchar           │
├─────────────────────────────┤
│ Creating flat mart table... │
└─────────────────────────────┘
┌───────────────────────────────────────┐
│                 info                  │
│                varchar                │
├───────────────────────────────────────┤
│ Flat mart table created successfully. │
└───────────────────────────────────────┘
┌──────────────┬─────────┐
│  table_name  │  count  │
│   varchar    │  int64  │
├──────────────┼─────────┤
│ Job Postings │ 1615930 │
└──────────────┴─────────┘
┌────────────────────────────────────────────────┐
│                      info                      │
│                    varchar                     │
├────────────────────────────────────────────────┤
│ Sample data from flat_mart.job_postings table: │
└────────────────────────────────────────────────┘
┌─────────┬──────────────────┬──────────────────────────────────┬──────────────────────┬───┬─────────────────┬────────────┬───────────────┬──────────────────────┐
│ job_id  │ job_title_short  │            job_title             │     job_location     │ … │ salary_hour_avg │ company_id │ company_name  │   skills_and_types   │
│  int32  │     varchar      │             varchar              │       varchar        │ … │     double      │   int32    │    varchar    │ struct(skill varcha… │
├─────────┼──────────────────┼──────────────────────────────────┼──────────────────────┼───┼─────────────────┼────────────┼───────────────┼──────────────────────┤
│ 1587270 │ Data Scientist   │ Data Science Business Partner    │ Porto, Portugal      │ … │            NULL │    1365324 │ beBee Careers │ [{'skill': c#, 'typ… │
│ 1587316 │ Data Engineer    │ Hiring Freshers Data Analytics/… │ Ludhiana, Punjab, I… │ … │            NULL │     630344 │ DirectionWay  │ [{'skill': python, … │
│ 1587356 │ Business Analyst │ Manager Data Analysis and Custo… │ NULL                 │ … │            NULL │    1365324 │ beBee Careers │ [{'skill': python, … │
│ 1587471 │ Data Engineer    │ Lead Product Manager - Data Eng… │ Bengaluru, Karnatak… │ … │            NULL │    1365324 │ beBee Careers │ [{'skill': python, … │
│ 1587519 │ Business Analyst │ Senior Business Analyst - Cloud… │ Toruń, Poland        │ … │            NULL │    1365324 │ beBee Careers │ [{'skill': aws, 'ty… │
└─────────┴──────────────────┴──────────────────────────────────┴──────────────────────┴───┴─────────────────┴────────────┴───────────────┴──────────────────────┘                                   18 columns (8 shown)
┌──────────────────────────────────────┐
│                 info                 │
│               varchar                │
├──────────────────────────────────────┤
│ Creating skills demand mart table... │
└──────────────────────────────────────┘
┌───────────────────────────────────────────────────┐
│                       info                        │
│                      varchar                      │
├───────────────────────────────────────────────────┤
│ Loading data into skills_mart.dim_skills table... │
└───────────────────────────────────────────────────┘
┌───────────────────────────────────────────────────────┐
│                         info                          │
│                        varchar                        │
├───────────────────────────────────────────────────────┤
│ Loading data into skills_mart.dim_date_month table... │
└───────────────────────────────────────────────────────┘
┌──────────────────────────────────────────────────────────────────┐
│                               info                               │
│                             varchar                              │
├──────────────────────────────────────────────────────────────────┤
│ Loading data into skills_mart.fact_skill_demand_monthly table... │
└──────────────────────────────────────────────────────────────────┘
┌────────────────────────────────────────────────┐
│                      info                      │
│                    varchar                     │
├────────────────────────────────────────────────┤
│ Skills demand mart table created successfully. │
└────────────────────────────────────────────────┘
┌───────────────────────────┬───────┐
│     'Skill Dimension'     │ count │
│          varchar          │ int64 │
├───────────────────────────┼───────┤
│ Skill Dimension           │   262 │
│ Date Month Dimension      │    30 │
│ Skill Demand Monthly Fact │ 52520 │
└───────────────────────────┴───────┘
┌────────────────────────────────────────────────┐
│                      info                      │
│                    varchar                     │
├────────────────────────────────────────────────┤
│ Sample data from skills_mart.dim_skills table: │
└────────────────────────────────────────────────┘
┌──────────┬─────────┬─────────────┐
│ skill_id │ skills  │    type     │
│  int32   │ varchar │   varchar   │
├──────────┼─────────┼─────────────┤
│        0 │ sql     │ programming │
│        1 │ python  │ programming │
│        2 │ r       │ programming │
│        3 │ go      │ programming │
│        4 │ matlab  │ programming │
└──────────┴─────────┴─────────────┘
┌────────────────────────────────────────────────────┐
│                        info                        │
│                      varchar                       │
├────────────────────────────────────────────────────┤
│ Sample data from skills_mart.dim_date_month table: │
└────────────────────────────────────────────────────┘
┌──────────────────┬───────┬───────┬─────────┬──────────────┬──────────────┐
│ month_start_date │ year  │ month │ quarter │ quarter_name │ year_quarter │
│       date       │ int32 │ int32 │  int32  │   varchar    │   varchar    │
├──────────────────┼───────┼───────┼─────────┼──────────────┼──────────────┤
│ 2023-01-01       │  2023 │     1 │       1 │ Q-1          │ 2023-Q1      │
│ 2023-02-01       │  2023 │     2 │       1 │ Q-1          │ 2023-Q1      │
│ 2023-03-01       │  2023 │     3 │       1 │ Q-1          │ 2023-Q1      │
│ 2023-04-01       │  2023 │     4 │       2 │ Q-2          │ 2023-Q2      │
│ 2023-05-01       │  2023 │     5 │       2 │ Q-2          │ 2023-Q2      │
└──────────────────┴───────┴───────┴─────────┴──────────────┴──────────────┘
┌───────────────────────────────────────────────────────────────┐
│                             info                              │
│                            varchar                            │
├───────────────────────────────────────────────────────────────┤
│ Sample data from skills_mart.fact_skill_demand_monthly table: │
└───────────────────────────────────────────────────────────────┘
┌──────────┬──────────────────┬──────────────────┬────────────────┬───────────────────────┬─────────────────────────────────┬──────────────────────────────────┐
│ skill_id │ month_start_date │ job_title_short  │ postings_count │ remote_postings_count │ health_insurance_postings_count │ no_degree_mention_postings_count │
│  int32   │       date       │     varchar      │     int32      │         int32         │              int32              │              int32               │
├──────────┼──────────────────┼──────────────────┼────────────────┼───────────────────────┼─────────────────────────────────┼──────────────────────────────────┤
│        0 │ 2023-01-01       │ Business Analyst │           1782 │                   120 │                             128 │                              437 │
│        0 │ 2023-01-01       │ Cloud Engineer   │            234 │                    15 │                               5 │                              117 │
│        0 │ 2023-01-01       │ Data Analyst     │          11309 │                   895 │                            1725 │                             3912 │
│        0 │ 2023-01-01       │ Data Engineer    │          12973 │                  1314 │                             703 │                             5331 │
│        0 │ 2023-01-01       │ Data Scientist   │           9867 │                   942 │                            1873 │                              443 │
└──────────┴──────────────────┴──────────────────┴────────────────┴───────────────────────┴─────────────────────────────────┴──────────────────────────────────┘
┌─────────────────────────────────┐
│              info               │
│             varchar             │
├─────────────────────────────────┤
│ Creating priority roles mart... │
└─────────────────────────────────┘
┌─────────────────────────────────────────────────────────┐
│                          info                           │
│                         varchar                         │
├─────────────────────────────────────────────────────────┤
│ Loading data into priority_mart.priority_roles table... │
└─────────────────────────────────────────────────────────┘
┌─────────────────────────────────────────────────────────────────┐
│                              info                               │
│                             varchar                             │
├─────────────────────────────────────────────────────────────────┤
│ Loading data into priority_mart.priority_jobs_snapshot table... │
└─────────────────────────────────────────────────────────────────┘
┌─────────────────────────────────────────────────┐
│                      info                       │
│                     varchar                     │
├─────────────────────────────────────────────────┤
│ Priority roles mart table created successfully. │
└─────────────────────────────────────────────────┘
┌──────────────────────────┬────────┐
│        table_name        │ count  │
│         varchar          │ int64  │
├──────────────────────────┼────────┤
│ Priority Roles Dimension │      3 │
│ Priority Jobs Snapshot   │ 575523 │
└──────────────────────────┴────────┘
┌──────────────────────────────────────────────────────┐
│                         info                         │
│                       varchar                        │
├──────────────────────────────────────────────────────┤
│ Sample data from priority_mart.priority_roles table: │
└──────────────────────────────────────────────────────┘
┌─────────┬──────────────────────┬──────────────┐
│ role_id │      role_name       │ priority_lvl │
│  int32  │       varchar        │    int32     │
├─────────┼──────────────────────┼──────────────┤
│       1 │ Data Engineer        │            2 │
│       2 │ Senior Data Engineer │            1 │
│       3 │ Software Engineer    │            3 │
└─────────┴──────────────────────┴──────────────┘
┌────────────────────────────────────────────────────────┐
│                          info                          │
│                        varchar                         │
├────────────────────────────────────────────────────────┤
│ Sample data from priority_mart.priority_jobs_snapshot: │
└────────────────────────────────────────────────────────┘
┌──────────────────────┬───────────┬──────────────┬────────────────────────────┐
│   job_title_short    │ job_count │ priority_lvl │         updated_at         │
│       varchar        │   int64   │    int32     │         timestamp          │
├──────────────────────┼───────────┼──────────────┼────────────────────────────┤
│ Data Engineer        │    391957 │            2 │ 2026-12-10 03:14:36.747933 │
│ Software Engineer    │     92271 │            3 │ 2026-12-10 03:14:36.747933 │
│ Senior Data Engineer │     91295 │            1 │ 2026-12-10 03:14:36.747933 │
└──────────────────────┴───────────┴──────────────┴────────────────────────────┘
┌───────────────────────────────────────────┐
│                   info                    │
│                  varchar                  │
├───────────────────────────────────────────┤
│ Updating roles for priority roles mart... │
└───────────────────────────────────────────┘
┌───────────────────────────────────────────────────────┐
│                         info                          │
│                        varchar                        │
├───────────────────────────────────────────────────────┤
│ Creating temp source table for priority roles mart... │
└───────────────────────────────────────────────────────┘
┌──────────────────────────────────────────────────────────────────┐
│                               info                               │
│                             varchar                              │
├──────────────────────────────────────────────────────────────────┤
│ Batch updating priority_jobs_snapshot for priority roles mart... │
└──────────────────────────────────────────────────────────────────┘
┌─────────────────────────────────────────────────┐
│                      info                       │
│                     varchar                     │
├─────────────────────────────────────────────────┤
│ Priority roles mart table updates successfully. │
└─────────────────────────────────────────────────┘
┌──────────────────────────────────────────────────────┐
│                         info                         │
│                       varchar                        │
├──────────────────────────────────────────────────────┤
│ Sample data from priority_mart.priority_roles table: │
└──────────────────────────────────────────────────────┘
┌─────────┬──────────────────────┬──────────────┐
│ role_id │      role_name       │ priority_lvl │
│  int32  │       varchar        │    int32     │
├─────────┼──────────────────────┼──────────────┤
│       1 │ Data Engineer        │            1 │
│       2 │ Senior Data Engineer │            1 │
│       3 │ Software Engineer    │            3 │
│       4 │ Data Scientist       │            3 │
└─────────┴──────────────────────┴──────────────┘
┌────────────────────────────────────────────────────────┐
│                          info                          │
│                        varchar                         │
├────────────────────────────────────────────────────────┤
│ Sample data from priority_mart.priority_jobs_snapshot: │
└────────────────────────────────────────────────────────┘
┌──────────────────────┬───────────┬──────────────┬────────────────────────────┐
│   job_title_short    │ job_count │ priority_lvl │         updated_at         │
│       varchar        │   int64   │    int32     │         timestamp          │
├──────────────────────┼───────────┼──────────────┼────────────────────────────┤
│ Data Engineer        │    391957 │            1 │ 2026-12-10 03:14:57.987868 │
│ Data Scientist       │    331002 │            3 │ 2026-12-10 03:14:57.987868 │
│ Software Engineer    │     92271 │            3 │ 2026-12-10 03:14:36.747933 │
│ Senior Data Engineer │     91295 │            1 │ 2026-12-10 03:14:36.747933 │
└──────────────────────┴───────────┴──────────────┴────────────────────────────┘
┌──────────────────────────┐
│           info           │
│         varchar          │
├──────────────────────────┤
│ Creating company mart... │
└──────────────────────────┘
┌─────────────────────────────────────────────────────┐
│                        info                         │
│                       varchar                       │
├─────────────────────────────────────────────────────┤
│ Loading data into company_mart.dim_company table... │
└─────────────────────────────────────────────────────┘
┌──────────────────────────────────────────────────────┐
│                         info                         │
│                       varchar                        │
├──────────────────────────────────────────────────────┤
│ Loading data into company_mart.dim_location table... │
└──────────────────────────────────────────────────────┘
┌─────────────────────────────────────────────────────────────────┐
│                              info                               │
│                             varchar                             │
├─────────────────────────────────────────────────────────────────┤
│ Loading data into company_mart.bridge_company_location table... │
└─────────────────────────────────────────────────────────────────┘
┌─────────────────────────────────────────────────────────────┐
│                            info                             │
│                           varchar                           │
├─────────────────────────────────────────────────────────────┤
│ Loading data into company_mart.dim_job_title_short table... │
└─────────────────────────────────────────────────────────────┘
┌───────────────────────────────────────────────────────┐
│                         info                          │
│                        varchar                        │
├───────────────────────────────────────────────────────┤
│ Loading data into company_mart.dim_job_title table... │
└───────────────────────────────────────────────────────┘
┌──────────────────────────────────────────────────────────┐
│                           info                           │
│                         varchar                          │
├──────────────────────────────────────────────────────────┤
│ Loading data into company_mart.bridge_job_title table... │
└──────────────────────────────────────────────────────────┘
┌────────────────────────────────────────────────────────┐
│                          info                          │
│                        varchar                         │
├────────────────────────────────────────────────────────┤
│ Loading data into company_mart.dim_date_month table... │
└────────────────────────────────────────────────────────┘
┌─────────────────────────────────────────────────────────────────────┐
│                                info                                 │
│                               varchar                               │
├─────────────────────────────────────────────────────────────────────┤
│ Loading data into company_mart.fact_company_hiring_monthly table... │
└─────────────────────────────────────────────────────────────────────┘
┌──────────────────────────────────────────┐
│                   info                   │
│                 varchar                  │
├──────────────────────────────────────────┤
│ Company mart table created successfully. │
└──────────────────────────────────────────┘
┌───────────────────────────┬──────────────┐
│        table_name         │ record_count │
│          varchar          │    int64     │
├───────────────────────────┼──────────────┤
│ Company Dimension         │       215940 │
│ Job Title Short Dimension │           10 │
│ Job Title Dimension       │       457950 │
│ Location Dimension        │        29916 │
│ Date Month Dimension      │           30 │
│ Company Location Bridge   │       556875 │
│ Job Title Bridge          │       457950 │
│ Company Hiring Fact       │       965738 │
└───────────────────────────┴──────────────┘
┌──────────────────────────────────────────────────┐
│                       info                       │
│                     varchar                      │
├──────────────────────────────────────────────────┤
│ Sample data from company_mart.dim_company table: │
└──────────────────────────────────────────────────┘
┌────────────┬────────────────────────┐
│ company_id │      company_name      │
│   int32    │        varchar         │
├────────────┼────────────────────────┤
│       4593 │ Metasys Technologies   │
│       4594 │ Guidehouse             │
│       4595 │ Protask                │
│       4596 │ Atria Wealth Solutions │
│       4597 │ ICONMA, LLC            │
└────────────┴────────────────────────┘
┌──────────────────────────────────────────────────────────┐
│                           info                           │
│                         varchar                          │
├──────────────────────────────────────────────────────────┤
│ Sample data from company_mart.dim_job_title_short table: │
└──────────────────────────────────────────────────────────┘
┌────────────────────┬───────────────────────────┐
│ job_title_short_id │      job_title_short      │
│       int32        │          varchar          │
├────────────────────┼───────────────────────────┤
│                  1 │ Business Analyst          │
│                  2 │ Cloud Engineer            │
│                  3 │ Data Analyst              │
│                  4 │ Data Engineer             │
│                  5 │ Data Scientist            │
│                  6 │ Machine Learning Engineer │
│                  7 │ Senior Data Analyst       │
│                  8 │ Senior Data Engineer      │
│                  9 │ Senior Data Scientist     │
│                 10 │ Software Engineer         │
└────────────────────┴───────────────────────────┘
  10 rows                              2 columns
┌────────────────────────────────────────────────────┐
│                        info                        │
│                      varchar                       │
├────────────────────────────────────────────────────┤
│ Sample data from company_mart.dim_job_title table: │
└────────────────────────────────────────────────────┘
┌──────────────┬──────────────────────────────────────────────────────────────────────┐
│ job_title_id │                              job_title                               │
│    int32     │                               varchar                                │
├──────────────┼──────────────────────────────────────────────────────────────────────┤
│            1 │  Celonis Data Engineer                                               │
│            2 │  Data and Reporting Analyst                                          │
│            3 │  GCP Data Engineer                                                   │
│            4 │  GenAI Data Scientist                                                │
│            5 │  Splunk Business Analyst                                             │
│            6 │  Staff, Data Scientist (SCM)                                         │
│            7 │ !! Data Engineer [W2] | FULLY REMOTE | Immediate Opportunity!!       │
│            8 │ !!urgent Hiring!! AWS Lead data engineer(Hybrid,W2 candidates only ) │
│            9 │ !HR DATA ANALYST                                                     │
│           10 │ !URGENT HIRING! Data Analyst (hybrid setup)                          │
└──────────────┴──────────────────────────────────────────────────────────────────────┘
┌───────────────────────────────────────────────────┐
│                       info                        │
│                      varchar                      │
├───────────────────────────────────────────────────┤
│ Sample data from company_mart.dim_location table: │
└───────────────────────────────────────────────────┘
┌─────────────┬─────────────┬────────────────────────┐
│ location_id │ job_country │      job_location      │
│    int32    │   varchar   │        varchar         │
├─────────────┼─────────────┼────────────────────────┤
│           1 │ Afghanistan │ Afghanistan            │
│           2 │ Afghanistan │ Afghanistan (+1 other) │
│           3 │ Afghanistan │ Anywhere               │
│           4 │ Afghanistan │ Bamyan, Afghanistan    │
│           5 │ Afghanistan │ Charikar, Afghanistan  │
│           6 │ Afghanistan │ Ghazni, Afghanistan    │
│           7 │ Afghanistan │ Jalalabad, Afghanistan │
│           8 │ Afghanistan │ Kabul, Afghanistan     │
│           9 │ Afghanistan │ Urgun, Afghanistan     │
│          10 │ Albania     │ Albania                │
└─────────────┴─────────────┴────────────────────────┘
┌─────────────────────────────────────────────────────┐
│                        info                         │
│                       varchar                       │
├─────────────────────────────────────────────────────┤
│ Sample data from company_mart.dim_date_month table: │
└─────────────────────────────────────────────────────┘
┌──────────────────┬───────┬───────┐
│ month_start_date │ YEAR  │ MONTH │
│       date       │ int32 │ int32 │
├──────────────────┼───────┼───────┤
│ 2025-06-01       │  2025 │     6 │
│ 2025-05-01       │  2025 │     5 │
│ 2025-04-01       │  2025 │     4 │
│ 2025-03-01       │  2025 │     3 │
│ 2025-02-01       │  2025 │     2 │
│ 2025-01-01       │  2025 │     1 │
│ 2024-12-01       │  2024 │    12 │
│ 2024-11-01       │  2024 │    11 │
│ 2024-10-01       │  2024 │    10 │
│ 2024-09-01       │  2024 │     9 │
└──────────────────┴───────┴───────┘
┌──────────────────────────────────────────────────────────────┐
│                             info                             │
│                           varchar                            │
├──────────────────────────────────────────────────────────────┤
│ Sample data from company_mart.bridge_company_location table: │
└──────────────────────────────────────────────────────────────┘
┌────────────┬──────────────────────────┬─────────────┬──────────────────────┬──────────────────────────────┐
│ company_id │       company_name       │ location_id │     job_country      │         job_location         │
│   int32    │         varchar          │    int32    │       varchar        │           varchar            │
├────────────┼──────────────────────────┼─────────────┼──────────────────────┼──────────────────────────────┤
│    1527195 │ Woodforest National Bank │       28670 │ United States        │ The Woodlands, TX            │
│     630344 │ DirectionWay             │        8016 │ India                │ Ludhiana, Punjab, India      │
│      10069 │ Luxoft                   │        8257 │ India                │ Shivamogga, Karnataka, India │
│    1365324 │ beBee Careers            │       17647 │ United Kingdom       │ Belfast, United Kingdom      │
│    1365324 │ beBee Careers            │       13388 │ Singapore            │ Singapore                    │
│    1365324 │ beBee Careers            │       17382 │ United Arab Emirates │ Ajman - United Arab Emirates │
│    1365324 │ beBee Careers            │       12947 │ Portugal             │ Vila Real, Portugal          │
│    1365324 │ beBee Careers            │       12806 │ Portugal             │ Coimbra, Portugal            │
│    1365324 │ beBee Careers            │        7636 │ India                │ Bengaluru, Karnataka, India  │
│    1365324 │ beBee Careers            │        2159 │ Canada               │ London, ON, Canada           │
└────────────┴──────────────────────────┴─────────────┴──────────────────────┴──────────────────────────────┘
┌───────────────────────────────────────────────────────┐
│                         info                          │
│                        varchar                        │
├───────────────────────────────────────────────────────┤
│ Sample data from company_mart.bridge_job_title table: │
└───────────────────────────────────────────────────────┘
┌────────────────────┬─────────────────┬──────────────┬──────────────────────────────────────────────────────────────────────┐
│ job_title_short_id │ job_title_short │ job_title_id │                              job_title                               │
│       int32        │     varchar     │    int32     │                               varchar                                │
├────────────────────┼─────────────────┼──────────────┼──────────────────────────────────────────────────────────────────────┤
│                  4 │ Data Engineer   │            1 │  Celonis Data Engineer                                               │
│                  4 │ Data Engineer   │            3 │  GCP Data Engineer                                                   │
│                  4 │ Data Engineer   │            7 │ !! Data Engineer [W2] | FULLY REMOTE | Immediate Opportunity!!       │
│                  4 │ Data Engineer   │            8 │ !!urgent Hiring!! AWS Lead data engineer(Hybrid,W2 candidates only ) │
│                  4 │ Data Engineer   │           14 │ "AWS Data Engineer" with "AWS Developer Certified"                   │
│                  4 │ Data Engineer   │           15 │ "AWS data engineer"                                                  │
│                  4 │ Data Engineer   │           16 │ "Azure Data Engineer - TSQL Programmer and Batch Developer"          │
│                  4 │ Data Engineer   │           17 │ "Azure Data Engineer"                                                │
│                  4 │ Data Engineer   │           21 │ "Copilot Data Engineer" AND "Fannie Mae"                             │
│                  4 │ Data Engineer   │           23 │ "Data Engineer III"                                                  │
└────────────────────┴─────────────────┴──────────────┴──────────────────────────────────────────────────────────────────────┘
┌──────────────────────────────────────────────────────────────────┐
│                               info                               │
│                             varchar                              │
├──────────────────────────────────────────────────────────────────┤
│ Sample data from company_mart.fact_company_hiring_monthly table: │
└──────────────────────────────────────────────────────────────────┘
┌────────────┬───────────────┬─────────────────┬────────────────┬──────────────────┬────────────────┬────────────────────┐
│ company_id │ company_name  │ job_title_short │  job_country   │ month_start_date │ postings_count │ median_salary_year │
│   int32    │    varchar    │     varchar     │    varchar     │       date       │     int32      │       double       │
├────────────┼───────────────┼─────────────────┼────────────────┼──────────────────┼────────────────┼────────────────────┤
│    1365324 │ beBee Careers │ Data Analyst    │ United States  │ 2025-05-01       │           2977 │               NULL │
│    1365324 │ beBee Careers │ Data Scientist  │ United States  │ 2025-05-01       │           1658 │               NULL │
│    1365324 │ beBee Careers │ Data Analyst    │ United States  │ 2025-02-01       │            800 │               NULL │
│    1365324 │ beBee Careers │ Data Analyst    │ United States  │ 2025-03-01       │            633 │               NULL │
│    1365324 │ beBee Careers │ Data Engineer   │ India          │ 2025-05-01       │            545 │               NULL │
│    1365324 │ beBee Careers │ Data Engineer   │ Canada         │ 2025-05-01       │            510 │               NULL │
│    1365324 │ beBee Careers │ Data Engineer   │ United Kingdom │ 2025-05-01       │            473 │               NULL │
│    1365324 │ beBee Careers │ Data Analyst    │ United States  │ 2025-06-01       │            471 │               NULL │
│    1365324 │ beBee Careers │ Data Engineer   │ Canada         │ 2025-06-01       │            470 │               NULL │
│    1365324 │ beBee Careers │ Data Scientist  │ United States  │ 2025-02-01       │            451 │               NULL │
└────────────┴───────────────┴─────────────────┴────────────────┴──────────────────┴────────────────┴────────────────────┘
*/