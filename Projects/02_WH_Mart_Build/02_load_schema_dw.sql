-- Step 2: DW - Load data from CSV files into the data warehouse schema

SELECT 'Loading data into data warehouse tables...' AS info;

SELECT 'Loading data into company_dim table...' AS info;

INSERT INTO company_dim (company_id, name)
SELECT company_id, name
FROM read_csv('https://storage.googleapis.com/sql_de/company_dim.csv', AUTO_DETECT=true);

SELECT 'Loading data into skills_dim table...' AS info;

INSERT INTO skills_dim (skill_id, skills, type)
SELECT skill_id, skills, type
FROM read_csv('https://storage.googleapis.com/sql_de/skills_dim.csv', AUTO_DETECT=true);

SELECT 'Loading data into job_postings_fact table...' AS info;

INSERT INTO job_postings_fact (
    job_id, company_id, job_title_short, job_title, job_location, 
    job_via, job_schedule_type, job_work_from_home, search_location, 
    job_posted_date, job_no_degree_mention, job_health_insurance, 
    job_country, salary_rate, salary_year_avg, salary_hour_avg
)
SELECT 
    job_id, company_id, job_title_short, job_title, job_location, 
    job_via, job_schedule_type, job_work_from_home, search_location, 
    job_posted_date, job_no_degree_mention, job_health_insurance, 
    job_country, salary_rate, salary_year_avg, salary_hour_avg
FROM read_csv('https://storage.googleapis.com/sql_de/job_postings_fact.csv', AUTO_DETECT=true);

SELECT 'Loading data into skills_job_dim table...' AS info;

INSERT INTO skills_job_dim (skill_id, job_id)
SELECT skill_id, job_id
FROM read_csv('https://storage.googleapis.com/sql_de/skills_job_dim.csv', AUTO_DETECT=true);

SELECT 'Data loaded into data warehouse tables successfully.' AS info;

SELECT 'Company Dimension' AS table_name, COUNT(*) AS count FROM company_dim
UNION ALL
SELECT 'Skills Dimension', COUNT(*) FROM skills_dim
UNION ALL
SELECT 'Job Postings Fact', COUNT(*) FROM job_postings_fact
UNION ALL
SELECT 'Skills Job Dimension', COUNT(*) FROM skills_job_dim;

SELECT 'Sample data from company_dim table:' AS info;
SELECT * FROM company_dim LIMIT 5;

SELECT 'Sample data from skills_dim table:' AS info;
SELECT * FROM skills_dim LIMIT 5;

SELECT 'Sample data from job_postings_fact table:' AS info;
SELECT * FROM job_postings_fact LIMIT 5;

SELECT 'Sample data from skills_job_dim table:' AS info;
SELECT * FROM skills_job_dim LIMIT 5;