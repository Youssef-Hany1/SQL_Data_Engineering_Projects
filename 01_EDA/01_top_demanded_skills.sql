/*
Question: What are the most in-demand skills for data engineers?
- Join job postings to inner join table similar to query 2
- Identify the top 10 in-demand skills for data engineers
- Focus on remote job postings
- Why? Retrieves the top 10 skills with the highest demand in the remote job market,
    providing insights into the most valuable skills for data engineers seeking remote work
*/

SELECT
    sd.skills,
    COUNT(*) AS demand_count
FROM skills_job_dim sjd
LEFT JOIN skills_dim sd
ON sjd.skill_id = sd.skill_id
LEFT JOIN job_postings_fact jpf
ON sjd.job_id = jpf.job_id
WHERE 
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = true
GROUP BY sd.skills
ORDER BY demand_count DESC
LIMIT 10;

/*
Key Insights:
- SQL & Python dominate: Tied at ~29K postings each—over 10K ahead of #3.
- Cloud is essential: AWS (17.8K) leads Azure (14.1K) and GCP (6.4K).
- Heavy Data Engineering skew: Spark, Airflow, Snowflake, Databricks, and Java dominate #5–#9; BI tools (Excel, Tableau, Power BI) are absent.

Output:
┌────────────┬──────────────┐
│   skills   │ demand_count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │        29221 │
│ python     │        28776 │
│ aws        │        17823 │
│ azure      │        14143 │
│ spark      │        12799 │
│ airflow    │         9996 │
│ snowflake  │         8639 │
│ databricks │         8183 │
│ java       │         7267 │
│ gcp        │         6446 │
└────────────┴──────────────┘
*/