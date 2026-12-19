Global Layoffs — Exploratory Data Analysis (MySQL)

Overview

This project uses MySQL to explore global company-layoff data. It builds on the data-cleaning stage and examines patterns across companies, industries, countries, funding stages, and time.

The goal is to practise analytical SQL and communicate useful findings from a real-world dataset. This is part of my portfolio as an aspiring Data Analyst.

Project Objectives

- Identify companies, industries, and countries with the highest recorded layoffs.
- Examine yearly and monthly layoff trends.
- Identify companies that recorded a 100% workforce layoff.
- Compare layoffs across funding stages.
- Investigate inconsistencies in company funding records.
- Practise analytical SQL using CTEs, subqueries, and window functions.

Tools Used

- MySQL — Data querying and analysis.
- MySQL Workbench — SQL development and execution.
- GitHub — Version control and documentation.

Repository Structure

Layoffs_Eda_project/
├── README.md
├── layoffs.csv
├── data_cleaning.sql
├── Layoffs_Exploratory_Analysis_Cleaned.sql
└── analysis_findings.md

File| Description
"layoffs.csv"| Source dataset.
"data_cleaning.sql"| SQL script for preparing and validating the data.
"Layoffs_Exploratory_Analysis_Cleaned.sql"| Main exploratory analysis queries.
"analysis_findings.md"| Summary of findings and limitations.
"README.md"| Project documentation.

Analysis Questions

1. How many records and total layoffs are in the cleaned dataset?
2. What period does the dataset cover?
3. Which companies recorded the highest cumulative layoffs?
4. Which industries recorded the highest layoffs?
5. Which countries had the highest recorded layoffs?
6. Which companies recorded a 100% workforce layoff?
7. How did layoffs vary by year?
8. What do the monthly layoff trends show?
9. Which companies have multiple recorded funding values?
10. Which industries had the highest layoffs in each year?

SQL Concepts Demonstrated

- Filtering and sorting: "WHERE", "ORDER BY", "LIMIT"
- Aggregate functions: "COUNT()", "SUM()", "AVG()", "MIN()", "MAX()"
- Grouping: "GROUP BY", "HAVING"
- Conditional logic: "CASE"
- Data handling: "COALESCE()", "NULLIF()", "TRIM()"
- Date functions: "YEAR()", "DATE_FORMAT()"
- Common Table Expressions (CTEs)
- Subqueries
- Window functions: "DENSE_RANK()" and "LAG()"
- Ranking and partitioning

Key Areas of Analysis

The project examines:

- Layoff totals by year, month, industry, country, and funding stage.
- Companies with the highest cumulative recorded layoffs.
- Companies with records showing a 100% layoff percentage.
- Industries ranked by layoffs within each year.
- Month-to-month changes in recorded layoffs.
- Inconsistencies in company funding records.

For detailed results, see "analysis_findings.md" (analysis_findings.md).

How to Run the Project

1. Clone or download this repository.
2. Open MySQL Workbench and connect to your MySQL server.
3. Create or select a database for the project.
4. Import "layoffs.csv" into a table.
5. Check the database and table references in the SQL scripts.
6. Run "data_cleaning.sql" to prepare and validate the data.
7. Run "Layoffs_Exploratory_Analysis_Cleaned.sql" to perform the analysis.
8. Compare your results with "analysis_findings.md".

Note: Run the scripts in the intended order and ensure that your table and column names match the imported dataset.

Data Limitations

- The dataset may not contain every layoff event.
- The 2023 data is partial and ends on 6 March 2023.
- Average layoff percentages are averages of recorded rows, not weighted estimates across all employees.
- Some companies have multiple recorded funding values. The highest recorded value is used for exploratory comparison, not as verified lifetime funding.
- Monthly "LAG()" comparisons use the previous month available in the query results. Months without qualifying records may be skipped.
- This is descriptive analysis and does not establish the causes of layoffs.

Related Project

"Layoffs Data Cleaning — MySQL" (https://github.com/joshuamakwale/layoffs-data-cleaning-mysql)

This repository covers the exploratory analysis stage, while the related repository documents the data-cleaning process.

Author

Joshua Makwale
Aspiring Data Analyst | Computer Science Student

"GitHub Profile" (https://github.com/joshuamakwale)
