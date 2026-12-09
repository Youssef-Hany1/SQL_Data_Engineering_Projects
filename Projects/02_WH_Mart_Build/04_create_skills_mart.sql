-- Step 4: Mart - Create skills demand mart table

DROP TABLE IF EXISTS skills_mart.fact_skill_demand_monthly;
DROP TABLE IF EXISTS skills_mart.dim_skills;
DROP TABLE IF EXISTS skills_mart.dim_date_month;

DROP SCHEMA IF EXISTS skills_mart CASCADE;

CREATE SCHEMA skills_mart;

SELECT 'Creating skills demand mart table...' AS info;

CREATE TABLE skills_mart.dim_skills (
    skill_id    INTEGER     PRIMARY KEY,
    skills      VARCHAR,
    type        VARCHAR
);

SELECT 'Loading data into skills_mart.dim_skills table...' AS info;
INSERT INTO skills_mart.dim_skills (skill_id, skills, type)
SELECT
    skill_id,
    skills,
    type
FROM skills_dim;

CREATE TABLE skills_mart.dim_date_month (
    month_start_date    DATE        PRIMARY KEY,
    year                INTEGER,
    month               INTEGER,
    quarter             INTEGER,
    quarter_name        VARCHAR,
    year_quarter        VARCHAR
);

SELECT 'Loading data into skills_mart.dim_date_month table...' AS info;
INSERT INTO skills_mart.dim_date_month (month_start_date, year, month, quarter, quarter_name, year_quarter)
SELECT
    DISTINCT DATE_TRUNC('month', job_posted_date)::DATE AS month_start_date,
    EXTRACT(YEAR FROM job_posted_date) AS year,
    EXTRACT(MONTH FROM job_posted_date) AS month,
    EXTRACT(QUARTER FROM job_posted_date) AS quarter,
    CONCAT('Q-', EXTRACT(QUARTER FROM job_posted_date)) AS quarter_name,
    CONCAT(EXTRACT(YEAR FROM job_posted_date), '-Q', EXTRACT(QUARTER FROM job_posted_date)) AS year_quarter
FROM job_postings_fact
ORDER BY month_start_date;

CREATE TABLE skills_mart.fact_skill_demand_monthly (
    skill_id                            INTEGER,
    month_start_date                    DATE,
    job_title_short                     VARCHAR,
    postings_count                      INTEGER,
    remote_postings_count               INTEGER,
    health_insurance_postings_count     INTEGER,
    no_degree_mention_postings_count    INTEGER,
    PRIMARY KEY (skill_id, month_start_date, job_title_short),
    FOREIGN KEY (skill_id) REFERENCES skills_mart.dim_skills(skill_id),
    FOREIGN KEY (month_start_date) REFERENCES skills_mart.dim_date_month(month_start_date)
);

SELECT 'Loading data into skills_mart.fact_skill_demand_monthly table...' AS info;
INSERT INTO skills_mart.fact_skill_demand_monthly (
    skill_id, month_start_date, job_title_short, postings_count, remote_postings_count, 
    health_insurance_postings_count, no_degree_mention_postings_count
)
WITH job_posting_prep AS (
    SELECT
        sjd.skill_id,
        DATE_TRUNC('month', jpf.job_posted_date)::DATE AS month_start_date,
        jpf.job_title_short,
        -- convert boolean flags
        CASE WHEN jpf.job_work_from_home = TRUE THEN 1 ELSE 0 END AS is_remote,
        CASE WHEN jpf.job_health_insurance = TRUE THEN 1 ELSE 0 END AS has_health_insurance,
        CASE WHEN jpf.job_no_degree_mention = TRUE THEN 1 ELSE 0 END AS no_degree_mentioned
    FROM job_postings_fact AS jpf
    INNER JOIN 
        skills_job_dim AS sjd
        ON jpf.job_id = sjd.job_id
)
SELECT
    skill_id,
    month_start_date,
    job_title_short,
    COUNT(*) AS postings_count,
    SUM(is_remote) AS remote_postings_count,
    SUM(has_health_insurance) AS health_insurance_postings_count,
    SUM(no_degree_mentioned) AS no_degree_mention_postings_count
FROM job_posting_prep
GROUP BY skill_id, month_start_date, job_title_short
ORDER BY skill_id, month_start_date, job_title_short;

SELECT 'Skills demand mart table created successfully.' AS info;

SELECT 'Skill Dimension', COUNT(*) AS count FROM skills_mart.dim_skills
UNION ALL
SELECT 'Date Month Dimension', COUNT(*) FROM skills_mart.dim_date_month
UNION ALL
SELECT 'Skill Demand Monthly Fact', COUNT(*) FROM skills_mart.fact_skill_demand_monthly;

SELECT 'Sample data from skills_mart.dim_skills table:' AS info;
SELECT * FROM skills_mart.dim_skills LIMIT 5;

SELECT 'Sample data from skills_mart.dim_date_month table:' AS info;
SELECT * FROM skills_mart.dim_date_month LIMIT 5;

SELECT 'Sample data from skills_mart.fact_skill_demand_monthly table:' AS info;
SELECT * FROM skills_mart.fact_skill_demand_monthly LIMIT 5;