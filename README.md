Global Layoffs — Exploratory Data Analysis (MySQL)

📊 Project Overview

This project explores global company layoffs using MySQL. It builds on the data-cleaning stage and investigates patterns across companies, industries, countries, funding stages, and time.

The goal is to turn real-world data into meaningful findings through SQL queries and exploratory data analysis.

This project is part of my journey toward becoming a Data Analyst.

🎯 Project Objectives

- Identify companies and industries with the highest recorded layoffs.
- Compare layoffs across countries and funding stages.
- Examine yearly and monthly layoff trends.
- Identify companies that recorded 100% workforce layoffs.
- Explore company funding records in relation to layoffs.
- Practise analytical SQL using CTEs, subqueries, and window functions.

🛠️ Tools Used

- MySQL – Data cleaning and exploratory analysis.
- MySQL Workbench – Writing and executing SQL queries.
- GitHub – Version control and project documentation.

📁 Repository Structure

Layoffs_Eda_project/
│
├── README.md
├── Layoffs_Exploratory_Analysis_Cleaned.sql
├── data_cleaning.sql
├── analysis_findings.md
└── layoffs.csv

File| Description
"layoffs.csv"| Source dataset used for the project.
"data_cleaning.sql"| SQL script for preparing and validating the dataset.
"Layoffs_Exploratory_Analysis_Cleaned.sql"| Main SQL file containing the exploratory analysis.
"analysis_findings.md"| Summary of findings, observations, and limitations.
"README.md"| Project documentation.

🔍 Analysis Questions

The analysis investigates questions such as:

1. How many records and total layoffs are in the cleaned dataset?
2. What period does the dataset cover?
3. Which companies recorded the highest number of layoffs?
4. Which industries were most affected?
5. Which countries experienced the highest recorded layoffs?
6. Which companies recorded complete workforce layoffs?
7. How did layoffs change across different years?
8. What were the monthly layoff trends?
9. Which companies had multiple recorded funding values?
10. Which industries had the highest layoffs in each year?

💻 SQL Techniques Used

This project demonstrates practical SQL concepts, including:

- "SELECT", "WHERE", "ORDER BY", and "LIMIT"
- Aggregate functions: "SUM()", "AVG()", "COUNT()", "MIN()", and "MAX()"
- "GROUP BY" and "HAVING"
- "CASE" statements
- "COALESCE()", "NULLIF()", and "TRIM()"
- Date functions: "YEAR()" and "DATE_FORMAT()"
- Common Table Expressions (CTEs)
- Window functions: "DENSE_RANK()" and "LAG()"
- Subqueries
- Data ranking and partitioning

📈 Key Findings

The analysis produced insights into:

- Yearly changes in global layoffs.
- Industries with the highest recorded layoffs.
- Companies with the largest cumulative layoffs.
- Countries most affected by layoffs.
- Differences in layoffs across funding stages.
- Monthly changes in recorded layoffs.
- Data-quality issues involving company funding records.

Detailed results and observations are documented in "analysis_findings.md" (analysis_findings.md).

⚙️ How to Run the Project

1. Clone or download this repository.
2. Open MySQL Workbench.
3. Create the database and import "layoffs.csv" into the appropriate table.
4. Run "data_cleaning.sql" to prepare and validate the dataset.
5. Run "Layoffs_Exploratory_Analysis_Cleaned.sql" to perform the exploratory analysis.
6. Review the query results and compare them with "analysis_findings.md".

Note: Check the database and table names in the SQL scripts before execution. Run the scripts in the intended order.

⚠️ Data Limitations

The results should be interpreted with care:

- The dataset may not contain every layoff event.
- 2023 is a partial year, ending on 6 March 2023.
- Average layoff percentages are record-level averages, not weighted estimates across all employees.
- Some companies have multiple recorded funding values. The highest recorded value is used as an exploratory comparison, not verified lifetime funding.
- Monthly "LAG()" comparisons use the previous month available in the query results, so months without qualifying records may be skipped.
- The analysis is descriptive and does not establish the causes of layoffs.

🔗 Related Project

Data Cleaning Project:

"Layoffs Data Cleaning – MySQL" (https://github.com/joshuamakwale/layoffs-data-cleaning-mysql)

This repository covers the exploratory analysis stage, while the related repository documents the data-cleaning process.

👨‍💻 Author

Joshua Makwale
Aspiring Data Analyst | Computer Science Student

"GitHub Profile" (https://github.com/joshuamakwale)

---

This project is part of my ongoing journey to develop practical data analytics skills using SQL.
