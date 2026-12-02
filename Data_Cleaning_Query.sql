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