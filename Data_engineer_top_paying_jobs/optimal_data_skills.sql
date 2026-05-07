with skills_demand as 
(
    SELECT 
        skills_dim.skill_id,
        skills,
        count(skills_dim.skill_id) as skill_count
    FROM 
        skills_dim

INNER JOIN skills_job_dim ON skills_dim.skill_id = skills_job_dim.skill_id
INNER JOIN job_postings_fact on skills_job_dim.job_id =job_postings_fact.job_id

where job_title_short ='Data Engineer'
and salary_year_avg is not NULL
--and job_country Ilike '%netherlands%'
group BY skills_dim.skill_id

)


, avg_salary_skill as 
(
    SELECT 
        skills_dim.skill_id,
        skills,
        round(avg(salary_year_avg), 0) as avg_salary
    FROM 
       job_postings_fact

INNER JOIN skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id 
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id

where job_title_short ='Data Engineer'
and salary_year_avg is not NULL
--and job_country Ilike '%netherlands%'
GROUP BY skills_dim.skill_id
)


SELECT 
    skills_demand.skill_id,
    skills_demand.skills,
    skills_demand.skill_count,
    avg_salary
from skills_demand

INNER join avg_salary_skill on
 skills_demand.skill_id = avg_salary_skill.skill_id

 WHERE skill_count > 100

ORDER BY 
    avg_salary desc,
    skill_count desc
    

LIMIT 10




/*this is another way to get the same resulsts 

SELECT 
    skills_dim.skill_id,
    skills_dim.skills,
    count(skills_job_dim.job_id) as job_demanad,
    round(avg(salary_year_avg), 0) as salary_avg
FROM 
job_postings_fact


INNER JOIN skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id 
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id

where job_title_short ='Data Engineer'
and salary_year_avg is not NULL



GROUP BY skills_dim.skill_id
HAVING  count(skills_job_dim.job_id) > 100


ORDER BY salary_avg DESC,
    job_demanad DESC

LIMIT 10

*/



