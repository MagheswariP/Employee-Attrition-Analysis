create database HR_attrition;

use HR_attrition;

select * from hr_attrition;

--Core Attrition KPIs

--Total Employee
select count(*) total_employee
from HR_Attrition;

--Employee left
select count(*) employee_left
from HR_Attrition
where Attrition = 1;

--Attrition Rate
--Attrition Rate = (Employees who left / Total Employees) * 100
Select cast(round(count(*)*100.0/ (select count(*) from HR_attrition),2) as decimal(10,2)) Attrition_Rate 
from HR_attrition
where Attrition = 1;

---------------------------------------------------------------------------------------------------------------------------------

--Department & Job Role Analysis

--Attrition by Department
select department,count(*) employee_left
from HR_attrition
where Attrition =1
group by Department
order by employee_left desc;

--Attrition percentage by Department 
select Department,
cast(Round (100.0 * sum(case 
                      when attrition =1 then 1 
                      else 0 end)/count(*),2
                      ) as decimal(10,2))Attrition_rate_percentage
from HR_attrition
group by Department
order by Attrition_rate_percentage desc;


--Attrition by Job Role
select JobRole,count(*) employee_left
from HR_attrition
where Attrition =1
group by JobRole
order by employee_left desc;

--Attrition percentage by job role
select JobRole,
cast(Round (100.0 * sum(case 
                   when attrition =1 then 1 
                   else 0 end)/count(*),2
                   )as decimal(10,2)) Attrition_rate_percentage
from HR_attrition
group by JobRole
order by Attrition_rate_percentage desc;

-----------------------------------------------------------------------------------------------------------------------------
--Overtime Impact
select overtime, count(*) total_employees,
sum(case when attrition =1 then 1 else 0 end) attrition_count,
cast(round(sum(case when attrition =1 then 1 else 0 end)* 100.0/count(*),2) as decimal(10,2)) attrition_rate
from HR_Attrition
group by OverTime

--------------------------------------------------------------------------------------------------------------------------
--Salary Analysis
--Average Monthly Income
select 
round (avg (monthlyincome),2)avg_monthly_income
from hr_attrition;

--Attrition by Salary (Low vs High)
select 
case
when MonthlyIncome <5000 then 'low salary'
when MonthlyIncome between 5000 and 10000 then 'medium salary'
else 'high salary'
end as salary_group,
count(*) total_employees,
sum(case 
    when attrition = 1 then 1 else 0 end) attrition_count,
cast(round(
sum(case 
    when attrition = 1 then 1 else 0 
    end)* 100.0/count(*), 2) as decimal(10,2))attrition_rate
from hr_attrition
group by 
case
when MonthlyIncome <5000 then 'low salary'
when MonthlyIncome between 5000 and 10000 then 'medium salary'
else 'high salary'
end
order by attrition_rate Desc;

---------------------------------------------------------------------------------------------------------------------------
---Experience & Promotion Analysis
--Attrition by Years at Company
select top 10
YearsAtCompany,
count(*) total_employees,
sum(case 
    when attrition = 1 then 1 else 0 
    end) attrition_count
from HR_Attrition
group by YearsAtCompany
order by YearsAtCompany;

--Early Attrition (Employees ≤ 2 Years)
select
count(*) early_attrition_count
from HR_Attrition
where Attrition =1
and YearsAtCompany <=2;

-----------------------------------------------------------------------------------------------------------------------------------
--Promotion Gap (Average Years Since Last Promotion for Attrition)
select
avg (yearssincelastpromotion) avg_promotion_gap_attrition
from HR_attrition
where Attrition =1;

------------------------------------------------------------------------------------------------------------------------------
--Satisfaction Analysis
--Attrition by Job Satisfaction
select
jobsatisfaction,
count(*) total_employees,
sum( case when attrition =1 then 1 else 0 end) attrition_count,
cast(round(sum(case 
             when attrition =1 then 1 else 0 
             end) *100.0/count(*),2)as decimal(10,2)) attrition_rate
from HR_Attrition
group by JobSatisfaction
order by attrition_rate desc;

------------------------------------------------------------------------------------------------------------------------------
--Age Group Analysis
select
count(*) total_employees,
sum(case when attrition =1 then 1 else 0 end) as attrition_count,
cast(round(sum(case 
               when attrition =1 then 1 else 0 
               end)* 100.0/ count(*),2) as decimal(10,2)) attrition_rate
from(
select *,
case
when age <30 then 'under 30'
when age between 30 and 40 then '30-40'
else 'above 40'
end as age_group
from hr_attrition ) t
group by age_group
order by attrition_rate desc;

-------------------------------------------------------------------------------------------------------------------------
--High Performer Attrition
select
performancerating,
count(*) total_employees,
sum(case 
    when attrition =1 then 1 else 0 
    end) attrition_count
from HR_Attrition
group by PerformanceRating;










