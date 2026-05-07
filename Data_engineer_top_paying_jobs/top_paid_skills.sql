SELECT 
    skills,
    round(avg(salary_year_avg), 0) as avg_salary
FROM skills_dim

INNER JOIN skills_job_dim ON skills_dim.skill_id = skills_job_dim.skill_id
INNER JOIN job_postings_fact on skills_job_dim.job_id =job_postings_fact.job_id

where job_title_short ='Data Analyst'
and salary_year_avg is not NULL
--and job_country Ilike '%netherlands%'
GROUP BY skills

ORDER BY avg_salary desc

LIMIT 5