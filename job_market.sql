                                     -- AI-JOB MARKET ANALYSIS

-- Creating a table 
CREATE TABLE job_market(
       job_id INTEGER PRIMARY KEY,
	   job_title VARCHAR(40),
	   company_size VARCHAR(20),
	   industry VARCHAR(20),
	   country VARCHAR(20),
	   job_type VARCHAR(20),
	   exp_level VARCHAR(20),
	   years_exp INTEGER,
	   education_level VARCHAR(20),
	   skills_python INTEGER,
	   skills_sql INTEGER,
	   skills_ml INTEGER,
	   skills_deep_learning INTEGER,
	   skills_cloud INTEGER,
	   salary NUMERIC(7,2),
	   job_posting_month INTEGER,
	   job_posting_year INTEGER,
	   hiring_urgency VARCHAR(20),
	   job_openings INTEGER
);

ALTER TABLE job_market
ALTER COLUMN salary TYPE NUMERIC(9,2);

SELECT * FROM job_market;

                               -- Important Business Questions
								
-- 1.Average salary by experience_level:

SELECT exp_level, ROUND(AVG(salary),2)AS avg_salary
FROM job_market
GROUP BY exp_level
ORDER BY avg_salary DESC;

-- 2.Average salary: has skills_ml = 1 vs 0:

SELECT skills_ml, ROUND(AVG(salary),2) AS avg_salary
FROM job_market
GROUP BY skills_ml;

-- 3.Does skills_cloud affect salary, same way skills_ml did?

SELECT skills_cloud, ROUND(AVG(salary),2) AS avg_salary
FROM job_market
GROUP BY skills_cloud;

-- 4.Does skills_deep_learning affect salary?

SELECT skills_deep_learning, ROUND(AVG(salary),2) AS avg_salary
FROM job_market
GROUP BY skills_deep_learning;

-- 5.Does job_type (Remote/Hybrid/onsite) affect salary?

SELECT job_type, ROUND(AVG(salary),2) AS avg_salary
FROM job_market
GROUP BY job_type
ORDER BY avg_salary DESC;

-- 6.Which country has the highest average salary for AI roles?

SELECT country, ROUND(AVG(salary), 2) AS avg_salary
FROM job_market
GROUP BY country
ORDER BY avg_salary DESC;

-- 7.Does company_size (Startup/MNC/Medium/Enterprise) affect salary?

SELECT company_size, ROUND(AVG(salary), 2) AS avg_salary
FROM job_market
GROUP BY company_size
ORDER BY avg_salary DESC;

-- 8.Does education_level affect salary — is a Master's actually worth more than Bachelor's in this data?

SELECT education_level, ROUND(AVG(salary), 2) AS avg_salary
FROM job_market
GROUP BY education_level
ORDER BY avg_salary DESC;

-- 9.What's the most common AI role being hired for?

SELECT job_title,COUNT(*) AS most_common
FROM job_market
GROUP BY job_title
ORDER BY most_common DESC;

-- 10.Are job openings increasing or decreasing year over year?

SELECT job_posting_year, SUM(job_openings) AS total_openings,
SUM(job_openings) - LAG(SUM(job_openings)) OVER (ORDER BY job_posting_year) AS previous_year_opening
FROM job_market
GROUP BY job_posting_year
ORDER BY job_posting_year;

-- 11. Does hiring_urgency (Low/Medium/High) correlate with job_openings count — do "urgent" postings actually have more open positions?

SELECT hiring_urgency, SUM(job_openings) AS jobs_avlb
FROM job_market
GROUP BY hiring_urgency
ORDER BY jobs_avlb DESC;

-- 12.Which specific job pays the most?

SELECT job_title, ROUND(AVG(salary), 2) AS avg_salary
FROM job_market
GROUP BY job_title
ORDER BY avg_salary DESC;

-- 13.Job-market summary:

SELECT exp_level, company_size, ROUND(AVG(salary), 2) AS avg_salary, COUNT(*) AS people_count
FROM job_market
GROUP BY exp_level, company_size
HAVING COUNT(*) > 300
ORDER BY avg_salary DESC;