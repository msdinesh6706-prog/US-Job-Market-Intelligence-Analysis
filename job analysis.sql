create database job;
use job;

select * from job_market_analysis limit 10;
alter table job_market_analysis drop column FIELD4;
select * from job_market_analysis;

SET SQL_SAFE_UPDATES = 0;
UPDATE job_market_analysis
SET 
Rating = CAST(REGEXP_SUBSTR(Company_Name, '[0-9]+\\.[0-9]+$') AS DECIMAL(3,1)),
Company_Name = TRIM(REGEXP_REPLACE(Company_Name, '[0-9]+\\.[0-9]+$', ''))
WHERE Company_Name REGEXP '[0-9]+\\.[0-9]+$';
SET SQL_SAFE_UPDATES = 1;

select
 count(*) as total_records,
 sum(job_title is null)as missing_job_title,
 sum(salary_estimate is null) as missing_salary,
 sum(company_name is null) as missing_company_name,
 sum(location is null) as missing_location,
 sum(headquarters is null) as missing_headquarters,
 sum(industry is null) as missing_industry,
 sum(sector is null) as missing_sectors from job_market_analysis;
 
 select ID, count(*) as duplicate_count from job_market_analysis group by ID having count(*) > 1;
 
 SELECT Job_Title,company_txt,Location,Salary_Estimate,COUNT(*) AS Total
FROM job_market_analysis GROUP BY Job_Title,company_txt,Location,Salary_Estimate HAVING COUNT(*) > 1;

set sql_safe_updates = 0;
update job_market_analysis set rating =null where rating = -1 and ID > 0;
update job_market_analysis set competitors= null where competitors = -1;
update job_market_analysis set seniority_by_title = null where seniority_by_title ='na';
update job_market_analysis set degree=null where degree='na';

select * from job_market_analysis where lower_salary > upper_salary;
select * from job_market_analysis where avg_salaryk <> (lower_salary + upper_salary) /2;

select 
min(lower_salary) as  minimum_salary,
max(upper_salary) as maximum_salary,
avg(avg_salaryk) as average_salary from job_market_analysis;

describe job_market_analysis;
SELECT DISTINCT company_txt FROM job_market_analysis ORDER BY company_txt;
select distinct job_title from job_market_analysis order by job_title;
select distinct industry from job_market_analysis order by industry;
select distinct job_location from job_market_analysis order by job_location;

SELECT * FROM job_market_analysis WHERE Python NOT IN (0,1) OR spark NOT IN (0,1) OR aws NOT IN (0,1) 
OR excel NOT IN (0,1) OR sql_ NOT IN (0,1);

select count(*) as total_records from job_market_analysis;
SELECT
COUNT(*) AS Total_Records,
COUNT(DISTINCT ID) AS Unique_IDs,
COUNT(DISTINCT company_txt) AS Unique_Companies,
COUNT(DISTINCT Job_Title) AS Unique_Job_Titles
FROM job_market_analysis;

select * from job_market_analysis;

SELECT COUNT(*) AS Total_Records
FROM job_market_analysis;
SELECT
COUNT(*) AS Total_Records,COUNT(DISTINCT ID) AS Unique_IDs,
COUNT(DISTINCT company_txt) AS Unique_Companies,COUNT(DISTINCT Job_Title) AS Unique_Job_Titles 
FROM job_market_analysis;

select job_location as state,
count(*) as total_jobs from job_market_analysis
group by Job_Location order by total_jobs desc;

select job_location as state,
round(avg(lower_salary),2) as average_minimum_salary,
round(avg(upper_salary),2) as average_maximum_salary from job_market_analysis
group by Job_Location order by average_maximum_salary desc;

select job_location as state,
round(avg(avg_salaryk),2) as average_salary from job_market_analysis
group by job_location order by average_salary desc;

select industry,
count(*) as total_job from job_market_analysis
where Industry is not null
group by industry order by total_job desc limit 5;

select company_txt as company,
count(*) as total_openings from job_market_analysis
group by company order by total_openings desc limit 10;

select job_title,
count(*) as total_job from job_market_analysis
group by Job_Title order by total_job desc limit 5;

select job_title,
count(*) as  total_job,
round(avg(lower_salary),2) as average_minimum_salary,
round(avg(upper_salary),2) as average_maximum_salary,
round(avg(avg_salaryk),2) as average_salary from job_market_analysis
group by job_title order by total_job desc limit  10;

select job_title,
count(*) as total_job,
sum(python)as python_job,sum(spark) as spark_job,sum(aws) as  aws_job,
sum(excel) as excel_job,sum(sql_) as sql_job,sum(sas) as sas_job,
sum(keras) as keras_job,sum(pytorch) as pytorch_job,sum(scikit) as scikit_job,
sum(tensor) as tensor_job,sum(hadoop) as hadoop_job,sum(tableau)  as tableau_job,
sum(bi) as bi_job,sum(flink)as flink_job,sum(mongo) as mongo_job,
sum(google_an) as google_job from job_market_analysis
group by job_title order by total_job desc limit 10;

select degree,count(*) as total_job,
round(avg(avg_salaryk),2) as average_salary,
round(avg(lower_salary),2) as average_minimum_salary,
round(avg(upper_salary),2) as average_maximum_salary from job_market_analysis
where degree is not null
group by degree order by total_job desc limit 10;



