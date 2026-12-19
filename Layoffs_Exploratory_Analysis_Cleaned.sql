/*
===============================================================================
PROJECT:       Layoffs Exploratory Data Analysis (EDA)
SOURCE FILE:   layoffs.csv
DATABASE:      layoffs

ABOUT THIS SCRIPT
-----------------
This script explores the layoffs dataset imported from layoffs.csv.
The CSV contains these columns:
    company, location, industry, total_laid_off, percentage_laid_off,
    date, stage, country, funds_raised_millions

TABLES USED
-----------
    layoffs           : raw table imported from the CSV file
    layoffs_staging2  : cleaned table created during the data-cleaning stage

Run the analysis against layoffs_staging2 so the results use the cleaned data.
The raw layoffs table is used only for the raw-versus-cleaned comparison.

NOTE
----
This script assumes the database and tables above already exist, and that
layoffs_staging2 contains the cleaned versions of the CSV columns.
===============================================================================
*/

USE layoffs;


/*=============================================================================
  1. DATASET OVERVIEW
  Purpose: Check the number of records and inspect a small sample of the data.
=============================================================================*/

-- Count the number of rows in the cleaned dataset.
SELECT
    COUNT(*) AS total_records
FROM layoffs_staging2;

-- Preview the first 10 rows to become familiar with the cleaned data.
SELECT
    *
FROM layoffs_staging2
LIMIT 10;


/*=============================================================================
  2. RAW DATA VS CLEANED DATA
  Purpose: Compare the total number of layoffs before and after cleaning.
  Note: SUM() ignores NULL values in total_laid_off.
=============================================================================*/

SELECT
    'Raw CSV import' AS dataset,
    COUNT(*) AS total_records,
    SUM(total_laid_off) AS total_laid_off
FROM layoffs

UNION ALL

SELECT
    'Cleaned dataset' AS dataset,
    COUNT(*) AS total_records,
    SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging2;


/*=============================================================================
  3. DATE RANGE AND YEARLY ANALYSIS
  Purpose: Identify the date coverage and the year with the highest layoffs.
=============================================================================*/

-- Find the earliest and latest dates represented in the cleaned dataset.
SELECT
    MIN(`date`) AS earliest_date,
    MAX(`date`) AS latest_date
FROM layoffs_staging2;

-- Find the year with the highest recorded total number of layoffs.
SELECT
    YEAR(`date`) AS layoff_year,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
WHERE `date` IS NOT NULL
  AND total_laid_off IS NOT NULL
GROUP BY YEAR(`date`)
ORDER BY total_layoffs DESC
LIMIT 1;


/*=============================================================================
  4. INDUSTRY ANALYSIS
  Purpose: Compare industries by total layoffs, average layoffs, and the
           average share of employees laid off per recorded event.
=============================================================================*/

-- Find the three industries with the highest total number of layoffs.
SELECT
    COALESCE(NULLIF(TRIM(industry), ''), 'Unknown') AS industry,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
WHERE total_laid_off IS NOT NULL
GROUP BY COALESCE(NULLIF(TRIM(industry), ''), 'Unknown')
ORDER BY total_layoffs DESC
LIMIT 3;

-- Find the three industries with the highest average layoffs per record.
SELECT
    COALESCE(NULLIF(TRIM(industry), ''), 'Unknown') AS industry,
    ROUND(AVG(total_laid_off), 2) AS average_layoffs_per_record,
    COUNT(total_laid_off) AS records_with_known_counts
FROM layoffs_staging2
WHERE total_laid_off IS NOT NULL
GROUP BY COALESCE(NULLIF(TRIM(industry), ''), 'Unknown')
ORDER BY average_layoffs_per_record DESC
LIMIT 3;

-- Compare the average layoff percentage by industry.
-- The source percentages are stored as decimals (for example, 0.25 = 25%).
-- AVG() is used instead of SUM(): percentages from separate events should not
-- be added together. This is an unweighted average across recorded events.
SELECT
    COALESCE(NULLIF(TRIM(industry), ''), 'Unknown') AS industry,
    ROUND(AVG(percentage_laid_off) * 100, 2) AS average_percentage_laid_off,
    COUNT(percentage_laid_off) AS records_with_known_percentages
FROM layoffs_staging2
WHERE percentage_laid_off IS NOT NULL
GROUP BY COALESCE(NULLIF(TRIM(industry), ''), 'Unknown')
ORDER BY average_percentage_laid_off DESC
LIMIT 3;


/*=============================================================================
  5. COMPANY ANALYSIS
  Purpose: Identify companies with the largest layoffs, full-workforce layoffs,
           and the highest number of records in the dataset.
=============================================================================*/

-- Find the five companies with the highest cumulative layoffs.
SELECT
    company,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
WHERE company IS NOT NULL
  AND total_laid_off IS NOT NULL
GROUP BY company
ORDER BY total_layoffs DESC
LIMIT 5;

-- Find companies whose recorded layoff event affected 100% of their workforce.
-- DISTINCT avoids repeating the same company when it appears in multiple rows.
SELECT DISTINCT
    company
FROM layoffs_staging2
WHERE percentage_laid_off = 1
  AND company IS NOT NULL
ORDER BY company;

-- Find the six companies that appear most often in the dataset.
-- This measures record frequency, not the number of employees laid off.
SELECT
    company,
    COUNT(*) AS number_of_records
FROM layoffs_staging2
WHERE company IS NOT NULL
GROUP BY company
ORDER BY number_of_records DESC
LIMIT 6;


/*=============================================================================
  6. GEOGRAPHIC ANALYSIS
  Purpose: Identify the countries and locations with the highest total layoffs.
=============================================================================*/

-- Find the five countries with the highest total layoffs.
SELECT
    country,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
WHERE country IS NOT NULL
  AND total_laid_off IS NOT NULL
GROUP BY country
ORDER BY total_layoffs DESC
LIMIT 5;

-- Find the five locations with the highest total layoffs.
-- Country is included so that cities with the same name in different countries
-- are not combined into one result.
SELECT
    location,
    country,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
WHERE location IS NOT NULL
  AND total_laid_off IS NOT NULL
GROUP BY location, country
ORDER BY total_layoffs DESC
LIMIT 5;


/*=============================================================================
  7. FUNDING-STAGE ANALYSIS
  Purpose: Compare the total and average layoffs across funding stages.
=============================================================================*/

-- Calculate total layoffs for each funding stage.
-- Blank or NULL stage values are grouped under 'Unknown'.
SELECT
    COALESCE(NULLIF(TRIM(stage), ''), 'Unknown') AS funding_stage,
    SUM(total_laid_off) AS total_layoffs,
    COUNT(total_laid_off) AS records_with_known_counts
FROM layoffs_staging2
WHERE total_laid_off IS NOT NULL
GROUP BY COALESCE(NULLIF(TRIM(stage), ''), 'Unknown')
ORDER BY total_layoffs DESC;

-- Calculate the average number of layoffs per record for each funding stage.
SELECT
    COALESCE(NULLIF(TRIM(stage), ''), 'Unknown') AS funding_stage,
    ROUND(AVG(total_laid_off), 2) AS average_layoffs_per_record,
    COUNT(total_laid_off) AS records_with_known_counts
FROM layoffs_staging2
WHERE total_laid_off IS NOT NULL
GROUP BY COALESCE(NULLIF(TRIM(stage), ''), 'Unknown')
ORDER BY average_layoffs_per_record DESC;


/*=============================================================================
  8. FUNDING DATA QUALITY CHECK
  Purpose: Check whether a company has more than one recorded funding value.
  This can help identify differences in funding values across company records.
=============================================================================*/

SELECT
    company,
    COUNT(DISTINCT funds_raised_millions) AS different_funding_values,
    MIN(funds_raised_millions) AS lowest_recorded_funding_millions,
    MAX(funds_raised_millions) AS highest_recorded_funding_millions
FROM layoffs_staging2
WHERE company IS NOT NULL
  AND funds_raised_millions IS NOT NULL
GROUP BY company
HAVING COUNT(DISTINCT funds_raised_millions) > 1
ORDER BY different_funding_values DESC, company;


/*=============================================================================
  9. COMPANY LAYOFFS VS FUNDING RANKINGS
  Purpose: Compare companies that rank highly in both cumulative layoffs and
           recorded funding.

  CTE 1 - company_summary:
      Summarises layoffs by company and keeps the highest recorded funding value.
  CTE 2 - ranked_companies:
      Uses DENSE_RANK() to rank companies by layoffs and funding separately.

  Note: MAX(funds_raised_millions) is used as the highest value recorded for
  each company. It is not necessarily a verified current funding total.
=============================================================================*/

WITH company_summary AS (
    SELECT
        company,
        SUM(total_laid_off) AS total_layoffs,
        MAX(funds_raised_millions) AS highest_recorded_funding_millions
    FROM layoffs_staging2
    WHERE company IS NOT NULL
    GROUP BY company
),
ranked_companies AS (
    SELECT
        company,
        total_layoffs,
        highest_recorded_funding_millions,
        DENSE_RANK() OVER (
            ORDER BY total_layoffs DESC
        ) AS layoffs_rank,
        DENSE_RANK() OVER (
            ORDER BY highest_recorded_funding_millions DESC
        ) AS funding_rank
    FROM company_summary
    WHERE total_layoffs IS NOT NULL
      AND highest_recorded_funding_millions IS NOT NULL
)
SELECT
    company,
    highest_recorded_funding_millions,
    total_layoffs,
    layoffs_rank,
    funding_rank,
    CASE
        WHEN layoffs_rank <= 10 AND funding_rank <= 10
            THEN 'In both top-10 groups'
        WHEN layoffs_rank <= 10
            THEN 'Top layoffs group only'
        WHEN funding_rank <= 10
            THEN 'Top funding group only'
    END AS comparison
FROM ranked_companies
WHERE layoffs_rank <= 10
   OR funding_rank <= 10
ORDER BY layoffs_rank, funding_rank, company;


/*=============================================================================
  10. MONTHLY LAYOFF TREND
  Purpose: Calculate the total layoffs recorded in each month.
=============================================================================*/

SELECT
    DATE_FORMAT(`date`, '%Y-%m') AS layoff_month,
    SUM(total_laid_off) AS monthly_layoffs,
    COUNT(total_laid_off) AS records_with_known_counts
FROM layoffs_staging2
WHERE `date` IS NOT NULL
  AND total_laid_off IS NOT NULL
GROUP BY DATE_FORMAT(`date`, '%Y-%m')
ORDER BY layoff_month;


/*=============================================================================
  11. TOP THREE INDUSTRIES BY YEAR
  Purpose: Find the three industries with the highest total layoffs in each year.

  CTE 1 - industry_year_totals:
      Calculates total layoffs for each industry in each year.
  CTE 2 - ranked_industries:
      Ranks industries separately within each year using PARTITION BY.
=============================================================================*/

WITH industry_year_totals AS (
    SELECT
        YEAR(`date`) AS layoff_year,
        COALESCE(NULLIF(TRIM(industry), ''), 'Unknown') AS industry,
        SUM(total_laid_off) AS total_layoffs
    FROM layoffs_staging2
    WHERE `date` IS NOT NULL
      AND total_laid_off IS NOT NULL
    GROUP BY
        YEAR(`date`),
        COALESCE(NULLIF(TRIM(industry), ''), 'Unknown')
),
ranked_industries AS (
    SELECT
        layoff_year,
        industry,
        total_layoffs,
        DENSE_RANK() OVER (
            PARTITION BY layoff_year
            ORDER BY total_layoffs DESC
        ) AS industry_rank
    FROM industry_year_totals
)
SELECT
    layoff_year,
    industry,
    total_layoffs,
    industry_rank
FROM ranked_industries
WHERE industry_rank <= 3
ORDER BY layoff_year, industry_rank, industry;


/*=============================================================================
  12. LARGEST SINGLE RECORDED LAYOFF EVENT
  Purpose: Return the record or records with the highest total_laid_off value.
  This is the largest single row/event, not a company's cumulative total.
=============================================================================*/

SELECT
    company,
    industry,
    location,
    country,
    `date`,
    stage,
    total_laid_off
FROM layoffs_staging2
WHERE total_laid_off = (
    SELECT MAX(total_laid_off)
    FROM layoffs_staging2
);


/*=============================================================================
  13. MONTH-OVER-MONTH CHANGE IN LAYOFFS
  Purpose: Compare each month's layoffs with the previous recorded month.

  CTE 1 - monthly_layoffs:
      Calculates monthly totals.
  CTE 2 - with_previous:
      Uses LAG() to bring in the previous row's monthly total.

  Note: Months with no recorded layoffs are absent from the source data. As a
  result, LAG() compares the previous month present in this monthly result set;
  it may not always mean the immediately preceding calendar month.
=============================================================================*/

WITH monthly_layoffs AS (
    SELECT
        DATE_FORMAT(`date`, '%Y-%m') AS layoff_month,
        SUM(total_laid_off) AS layoffs
    FROM layoffs_staging2
    WHERE `date` IS NOT NULL
      AND total_laid_off IS NOT NULL
    GROUP BY DATE_FORMAT(`date`, '%Y-%m')
),
with_previous AS (
    SELECT
        layoff_month,
        layoffs,
        LAG(layoffs) OVER (
            ORDER BY layoff_month
        ) AS previous_month_layoffs
    FROM monthly_layoffs
)
SELECT
    layoff_month,
    layoffs,
    previous_month_layoffs,
    layoffs - previous_month_layoffs AS change_in_layoffs,
    ROUND(
        100 * (layoffs - previous_month_layoffs)
        / NULLIF(previous_month_layoffs, 0),
        2
    ) AS percentage_change
FROM with_previous
WHERE previous_month_layoffs IS NOT NULL
ORDER BY change_in_layoffs DESC, layoff_month;


/*=============================================================================
  END OF EXPLORATORY ANALYSIS
  SQL concepts practised in this project:
      - SELECT, WHERE, ORDER BY, LIMIT
      - Aggregate functions: COUNT, SUM, AVG, MIN, MAX
      - GROUP BY and HAVING
      - NULL handling: COALESCE, NULLIF, TRIM
      - Date functions: YEAR, DATE_FORMAT
      - CTEs (WITH)
      - Window functions: DENSE_RANK, LAG
      - Conditional logic: CASE
=============================================================================*/
