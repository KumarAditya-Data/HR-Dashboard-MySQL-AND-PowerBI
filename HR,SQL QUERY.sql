USE PROJECT;
SELECT * FROM hr;

ALTER TABLE hr
CHANGE COLUMN ï»¿id emp_id VARCHAR(20) NULL;

-- DESCRIBE hr

SELECT COLUMN_NAME, data_type 
FROM information_schema.ColumnS
WHERE TABLE_NAME = 'hr';

UPDATE hr
SET birthdate= CASE
WHEN birthdate LIKE '%/%' THEN date_format(str_to_date(birthdate,'%m/%d/%Y'), '%Y-%m-%d')
WHEN birthdate LIKE '%-%' THEN date_format(str_to_date(birthdate,'%m-%d-%Y'), '%Y-%m-%d')
ELSE NULL END;

ALTER TABLE hr
MODIFY COLUMN birthdate DATE;

UPDATE hr
SET hire_date= CASE
WHEN hire_date LIKE '%/%' THEN date_format(str_to_date(hire_date,'%m/%d/%Y'), '%Y-%m-%d')
WHEN hire_date LIKE '%-%' THEN date_format(str_to_date(hire_date,'%m-%d-%Y'), '%Y-%m-%d')
ELSE NULL END;

ALTER TABLE hr
MODIFY COLUMN hire_date DATE;


UPDATE hr
SET termdate = DATE(str_to_date(termdate,'%Y-%m-%d %H:%i:%s UTC'))
WHERE termdate IS NOT NULL  AND termdate != ' ';

ALTER TABLE hr
MODIFY COLUMN termdate DATE;
-- SELECT * FROM hr

ALTER TABLE hr ADD COLUMN age INT;

UPDATE hr
SET age = TIMESTAMPDIFF(YEAR, birthdate, curdate());

SELECT 
MIN(age)AS youngest,
MAX(age) AS oldest
FROM hr;

SELECT count(*) FROM hr 
WHERE age <18;
SET sql_mode = '';
SELECT birthdate, age FROM hr;

-- '0000-00-00' = REFERRING CURRENTLY WORKING EMPLOYEES IN THE COMPANY.

-------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- QUESTION 1
-- WHAT IS THE GENDER BREAKDOWN OF EMPLOYEES IN THE COMPANY?

SELECT gender, count(*) AS gender_count
FROM hr
WHERE age >=18 AND termdate = '0000-00-00'
GROUP BY gender;
-------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- QUESTION 2
-- WHAT IS  THE RACE/ETHNICITY BREAKDOWN OF EMPLOYEES IN THE COMPANY?

SELECT race, COUNT(*) AS race_count
FROM hr
WHERE age >=18 AND termdate = '0000-00-00'
GROUP BY race
ORDER  BY count(*) DESC;
-------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- QUESTION 3
-- WHAT IS THE AGE DISTRIBUTION OF EMPLOYEES IN THE COMPANY?

SELECT 
MIN(age) AS youngest,
MAX(age) AS oldest
FROM hr
WHERE age >=18 AND termdate = '0000-00-00';

SELECT 
CASE
WHEN age >= 18 AND age< 24 THEN '18-24'
WHEN age >= 25 AND age< 34 THEN '25-34'
WHEN age >= 35 AND age< 44 THEN '35-44'
WHEN age >= 45 AND age< 54 THEN '45-54'
WHEN age >= 55 AND age< 64 THEN '55-64'
ELSE '65+'
END AS age_group,
COUNT(*) AS count
FROM hr
WHERE age >=18 AND termdate = '0000-00-00'
GROUP BY age_group
ORDER BY age_group;


SELECT 
CASE
WHEN age >= 18 AND age< 24 THEN '18-24'
WHEN age >= 25 AND age< 34 THEN '25-34'
WHEN age >= 35 AND age< 44 THEN '35-44'
WHEN age >= 45 AND age< 54 THEN '45-54'
WHEN age >= 55 AND age< 64 THEN '55-64'
ELSE '65+'
END AS age_group,gender,
COUNT(*) AS count
FROM hr
WHERE age >=18 AND termdate = '0000-00-00'
GROUP BY age_group,gender
ORDER BY age_group,gender;

-------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- QUESTION 4
-- HOW MANY EMPLOYEES WORK AT HEADQUATERS VERSUS REMOTE LOCATIONS?

SELECT location,
COUNT(*) AS count
FROM hr
WHERE age >=18 AND termdate = '0000-00-00'
GROUP BY location;

-------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- QUESTION 5
-- WHAT IS THE AVERAGE LEMGHT OF EMPLOYMENT FOR EMPLOYEES WHO HAVE BEEN TERMINATED?

SELECT 
ROUND(AVG(DATEDIFF(termdate,hire_date))/365,0) AS avg_len_employment
FROM hr
WHERE termdate <= CURDATE() AND termdate <> '0000-00-00' AND age >=18;
-------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- QUESTION 6
-- HOW DOES THE GENDER DISTRIBUTION VARY ACRESS DEPARTMENT AND JOB TITLE?

SELECT
gender, department,COUNT(*) AS count
FROM hr
WHERE age >=18 AND termdate = '0000-00-00'
GROUP BY gender, department
ORDER BY department;

-------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- QUESTION 7
-- WHAT IS THE DISTRIBUTION OF JOB TITILES ACROSS THE COMPANY?-- 

SELECT 
jobtitle, count(*) AS count
FROM hr
WHERE age >=18 AND termdate = '0000-00-00'
GROUP BY jobtitle
ORDER BY jobtitle DESC;

-------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- QUESTION 8
-- WHICH DEPARTMENT HAS HIGHTES TEROVER RATE?
SELECT 
department,
total_count,
terminated_count,
terminated_count/total_count AS terminated_rate
FROM(
SELECT department,
count(*) AS total_count,
sum(CASE WHEN termdate<>'0000-00-00' AND termdate <= CURDATE() THEN 1 ELSE 0 END) AS terminated_count
FROM hr
WHERE age >= 18
GROUP BY department)AS subquery
ORDER BY terminated_rate DESC;
-------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- QUESTION 9
-- WHAT IS THE DISTRIBUTION OF EMPLOYEES ACROSS LOCATION BY CITY AND STATE?

SELECT 
location_state, 
COUNT(*) AS count
FROM hr
WHERE age >=18 AND termdate = '0000-00-00'
GROUP BY location_state
ORDER BY count DESC;
-------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- QUESTION 10
-- HOW HAS THE COMPANY'S EMPLOYEES COUNT CHNAGES OVER TIME BASED ON HIR ADN TERM DATE?

SELECT
year,
hires,
termination,
hires-termination AS net_change,
ROUND((hires-termination)/hires*100,2)AS net_chnage_persent
FROM(
SELECT year(hire_date) AS year,
COUNT(*)AS hires,
SUM(CASE WHEN termdate<>'0000-00-00' AND termdate<= curdate() THEN 1 ELSE 0 END)AS termination
FROM hr
WHERE age >=18
GROUP BY year(hire_date) 
) AS subquery
ORDER BY year ASC;
-------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- QUESTION 11
-- WHAT IS THE TENURE DISTRIBUTION OF EACH DEPARTMENT?

SELECT department,
round(AVG(datediff(termdate,hire_date)/365),0) AS avg_tenur
from hr
WHERE termdate <= curdate() AND termdate <> '0000-00-00' AND age>= 18
GROUP BY department
