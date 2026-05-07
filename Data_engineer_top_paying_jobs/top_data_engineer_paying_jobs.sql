SELECT
    job_id,
    job_title_short,
    salary_year_avg,
    company_name,
    job_location,
    job_schedule_type,
    job_work_from_home
FROM
job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id

WHERE job_title_short like 'Data Engineer'
and salary_year_avg is not NULL
AND job_work_from_home = TRUE
ORDER BY salary_year_avg DESC

LIMIT 10