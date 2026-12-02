# HR-Dashboard-MySQL-AND-PowerBI
<img width="1390" height="702" alt="Screenshot 2026-12-02 152609" src="https://github.com/user-attachments/assets/a6693e38-be12-452e-bb2c-e8daaee724a7" />
# Data Used
Data - HR Data with over 22000 rows from the year 2000 to 2020.

Data Cleaning & Analysis - MySQL Workbench

Data Visualization - PowerBI

# HR Workforce & Attrition Analytics (MySQL & Power BI)

An end-to-end data cleaning, SQL querying, and Power BI reporting project analyzing **22,214 employee records** across **13 departments** (`Engineering`, `Accounting`, `Human Resources`, `Sales`, `Training`, `Services`, `Business Development`, `Research and Development`, `Support`, `Product Management`, `Marketing`, `Legal`, and `Auditing`).

## Key Highlights & Findings
* **Data Hygiene & Feature Engineering (MySQL):** Standardized mixed date strings (`%m/%d/%Y`, `%m-%d-%Y`, and UTC timestamps), renamed the BOM-prefixed `id` column to `emp_id`, calculated employee `age` via `TIMESTAMPDIFF(YEAR, birthdate, CURDATE())`, filtered `age >= 18`, and separated active vs. terminated employees (`termdate`).
* **Workforce & Location Split:** Tracked **74.97% (13K)** Headquarters vs. **25.03% (4K)** Remote distribution, geographic concentration across US states (led by **Ohio**), and a **9-year** average employment tenure among terminated employees.
* **Demographics, Tenure & Turnover:** Evaluated gender and race/ethnicity distributions, age brackets (**35–44** at **4.6K**, **25–34** at **4.4K**, **45–54** at **4.3K**), yearly hire-vs.-termination trends (2000–2020), and departmental turnover rates (up to **0.20**).

## Repository Structure
* `Human Resources.csv` — Raw HR dataset (22,214 records).
* `Data_Cleaning_Query.sql` — Schema fixes, date/timestamp normalization, and age calculation.
* `HR Data Questions.sql` — 11 business questions covering demographics, attrition, tenure, and hiring trends.
* `HR,SQL QUERY.sql` — Complete SQL cleaning and analytical queries.
* `HRPDF.pdf` — Exported Power BI HR Employee Distribution Report.

## Tools & Skills Demonstrated
* **MySQL:** Data cleaning, `STR_TO_DATE`, `DATE_FORMAT`, `TIMESTAMPDIFF`, `DATEDIFF`, `CASE WHEN` conditional aggregation, subqueries, `GROUP BY` / `ORDER BY`.
* **Power BI:** Demographic & departmental bar charts, geographic map visual, KPI cards, and cross-filtered HR distribution reporting.

# Questions

1. What is the gender breakdown of employees in the company?
2. What is the race/ethnicity breakdown of employees in the company?
3. What is the age distribution of employees in the company?
4. How many employees work at headquarters versus remote locations?
5. What is the average length of employment for employees who have been terminated?
6. How does the gender distribution vary across departments and job titles?
7. What is the distribution of job titles across the company?
8. Which department has the highest turnover rate?
9. What is the distribution of employees across locations by state?
10. How has the company's employee count changed over time based on hire and term dates?
11. What is the tenure distribution for each department?


# Limitations

1. Some records had negative ages and these were excluded during querying(967 records). Ages used were 18 years and above.
Some termdates were far into the future and were not included in the analysis(1599 records). The only term dates used were those less than or equal to the current date.

2. The average tenure for each department is about 8 years with Legal and Auditing having the highest and Services, Sales and Marketing having the lowest.
