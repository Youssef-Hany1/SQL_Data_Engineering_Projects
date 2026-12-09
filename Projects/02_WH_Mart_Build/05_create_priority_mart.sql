-- Step 5: Mart - Create priority roles mart

DROP TABLE IF EXISTS priority_mart.priority_jobs_snapshot;
DROP TABLE IF EXISTS priority_mart.priority_roles;

DROP SCHEMA IF EXISTS priority_mart CASCADE;

CREATE SCHEMA priority_mart;

SELECT 'Creating priority roles mart...' AS info;

CREATE TABLE priority_mart.priority_roles (
    role_id         INTEGER     PRIMARY KEY,
    role_name       VARCHAR,
    priority_lvl    INTEGER
);

SELECT 'Loading data into priority_mart.priority_roles table...' AS info;
INSERT INTO priority_mart.priority_roles (role_id, role_name, priority_lvl)
VALUES
    (1, 'Data Engineer',        2),
    (2, 'Senior Data Engineer', 1),
    (3, 'Software Engineer',    3);

CREATE TABLE priority_mart.priority_jobs_snapshot (
  job_id              INTEGER   PRIMARY KEY,
  job_title_short     VARCHAR,
  company_name        VARCHAR,
  job_posted_date     TIMESTAMP,
  salary_year_avg     DOUBLE,
  priority_lvl        INTEGER,
  updated_at          TIMESTAMP
);

SELECT 'Loading data into priority_mart.priority_jobs_snapshot table...' AS info;
INSERT INTO priority_mart.priority_jobs_snapshot ( 
  job_id,
  job_title_short,
  company_name,
  job_posted_date,
  salary_year_avg,
  priority_lvl,
  updated_at
)
SELECT 
  jpf.job_id,
  jpf.job_title_short,
  cd.name AS company_name,
  jpf.job_posted_date,
  jpf.salary_year_avg,
  r.priority_lvl,
  CURRENT_TIMESTAMP
FROM
    job_postings_fact AS jpf
LEFT JOIN 
    company_dim AS cd
    ON jpf.company_id = cd.company_id
INNER JOIN 
    priority_mart.priority_roles AS r
    ON jpf.job_title_short = r.role_name;

SELECT 'Priority roles mart table created successfully.' AS info;

SELECT 'Priority Roles Dimension' AS table_name, COUNT(*) AS count FROM priority_mart.priority_roles
UNION ALL
SELECT 'Priority Jobs Snapshot', COUNT(*) FROM priority_mart.priority_jobs_snapshot;

SELECT 'Sample data from priority_mart.priority_roles table:' AS info;
SELECT * FROM priority_mart.priority_roles;

SELECT 'Sample data from priority_mart.priority_jobs_snapshot:' AS info;
SELECT 
    job_title_short,
    COUNT(*) AS job_count,
    MIN(priority_lvl) AS priority_lvl,
    MIN(updated_at) AS updated_at
FROM priority_mart.priority_jobs_snapshot
GROUP BY job_title_short
ORDER BY job_count DESC;