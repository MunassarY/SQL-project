SELECT 
    skills,
    count(skills_dim.skill_id) as skill_count
FROM skills_dim

INNER JOIN skills_job_dim ON skills_dim.skill_id = skills_job_dim.skill_id
INNER JOIN job_postings_fact on skills_job_dim.job_id =job_postings_fact.job_id

where job_title_short ='Data Engineer'
and job_country Ilike '%netherlands%'
group BY skills

ORDER BY skill_count desc

LIMIT 5