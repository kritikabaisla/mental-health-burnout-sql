create database tech;
use tech;
-- data cleaning
-- checking null values
select * from health_burnout
where stress_level =0 or burnout_score=0;
-- check duplicates
-- The dataset did not contain a unique identifier (employee_id).
SELECT 
age, gender, job_role, experience_years, company_size, work_mode, work_hours_per_week, overtime_hours, meetings_per_day,
deadlines_missed, job_satisfaction, manager_support, work_life_balance, sleep_hours, physical_activity_days, screen_time_hours,  
caffeine_intake, social_support_score, has_therapy, stress_level, anxiety_score, depression_score, burnout_score, burnout_level,
seeks_professional_help,
COUNT(*) AS count
FROM health_burnout
GROUP BY 
age, gender, job_role, experience_years, company_size, work_mode, work_hours_per_week, overtime_hours, meetings_per_day, 
deadlines_missed, job_satisfaction, manager_support, work_life_balance, sleep_hours, physical_activity_days, screen_time_hours,
caffeine_intake,social_support_score, has_therapy, stress_level, anxiety_score, depression_score, burnout_score, burnout_level, 
seeks_professional_help
HAVING COUNT(*) > 1;
-- basic exploration
select count(*) from health_burnout;
select distinct job_role from health_burnout;
select max(stress_level),min(stress_level) from health_burnout;
-- finding buisness insights from data
-- Q1 Which job roles experience the highest burnout?
select job_role, round(avg(burnout_score),2) as 'avg_burnout'
from health_burnout
group by job_role
order by avg_burnout desc; 
-- Q2 How does stress level impact productivity?
select stress_level, ROUND(AVG(job_satisfaction), 2) AS avg_satisfaction,
ROUND(AVG(burnout_score), 2) AS avg_burnout
FROM health_burnout
GROUP BY stress_level
ORDER BY stress_level desc;
-- Q3 Does working hours affect burnout?
select 
CASE 
    WHEN work_hours_per_week < 40 THEN 'Low Work'
	WHEN work_hours_per_week BETWEEN 40 AND 50 THEN 'Normal'
	ELSE 'Overworked'
    END AS work_category,
    COUNT(*) AS total_employees,
    ROUND(AVG(burnout_score), 2) AS avg_burnout
FROM health_burnout
GROUP BY work_category
ORDER BY avg_burnout DESC;
-- Q4 Do remote workers experience less stress?
select work_mode,
count(*) as total_employees,round(avg(stress_level),2) as avg_stress from health_burnout
group by work_mode
order by avg_stress desc;
-- Q5 Which age group is most affected by burnout?
select 
case
when age<30 then 'young'
when age  between 30 and 45 then 'midage'
else 'senior'
end as age_group,
count(*) as 'total_employees',
round(avg(burnout_score),2) as avg_burnout
from health_burnout
group by age_group
order by avg_burnout;
-- Q6 What is the relationship between job satisfaction and burnout?
SELECT job_satisfaction,
       round(AVG(burnout_score),2) as avg_burnout
FROM health_burnout
GROUP BY job_satisfaction
ORDER BY avg_burnout desc;
-- Q7 Which job roles have highest burnout AND high stress?
select job_role,
round(avg(stress_level),2) as avg_stress,
round(AVG(burnout_score),2) as avg_burnout
from health_burnout
group by job_role
having avg_stress<6  and avg_burnout<4;
-- Q8 Top 10 most burned-out employees
select * from(select *,
rank() over(order by burnout_score desc) as 'RANK'
from health_burnout) t
where t.RANK <= 10;
-- Q9. Burnout distribution (Low / Medium / High) and percentage
SELECT 
CASE 
   WHEN burnout_score < 4 THEN 'Low'
   WHEN burnout_score BETWEEN 4 AND 7 THEN 'Medium'
   ELSE 'High'
    END AS burnout_category,
    COUNT(*) AS total_people,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM health_burnout), 2) AS percentage
FROM health_burnout
GROUP BY burnout_category;
-- Q10 Which employees are at highest burnout risk within each job role?
SELECT *
FROM (
    SELECT 
        job_role,
        age,
        gender,
        burnout_score,
        stress_level,
        RANK() OVER (
            PARTITION BY job_role 
            ORDER BY burnout_score DESC
        ) AS rank_within_role
    FROM health_burnout
) t
WHERE t.rank_within_role <= 3;