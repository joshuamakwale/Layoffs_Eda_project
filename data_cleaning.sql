/*
===============================================================================
PROJECT: Layoffs Data Cleaning
DATABASE: layoffs
SOURCE: data/layoffs.csv

PURPOSE
-------
Import and clean the layoffs dataset in MySQL 8.0+.

IMPORTANT
---------
1. Import layoffs.csv into a table named `layoffs` in the `layoffs` database.
2. This script creates/recreates `layoffs_staging` and `layoffs_staging2`.
3. It intentionally uses ONE deduplication insert with ROW_NUMBER().
   Do not append a second insert into layoffs_staging2; that would duplicate
   rows that have a row number of 1.
4. Review the results before using the cleaned table for analysis.

AI USE DISCLOSURE
-----------------
AI assistance was used to help review, restructure, comment on, and document
parts of this SQL workflow. The project owner should run the script, inspect
the results, and verify the final database output.
===============================================================================
*/

USE layoffs;

-- Step 1: Inspect the raw import.
SELECT COUNT(*) AS raw_record_count
FROM layoffs;

SELECT *
FROM layoffs
LIMIT 10;

-- Step 2: Recreate a staging copy of the raw table.
DROP TABLE IF EXISTS layoffs_staging;
CREATE TABLE layoffs_staging LIKE layoffs;

INSERT INTO layoffs_staging
SELECT *
FROM layoffs;

-- Step 3: Recreate the cleaned staging table.
-- ROW_NUMBER() assigns 1 to one retained copy of each exact duplicate group.
DROP TABLE IF EXISTS layoffs_staging2;

CREATE TABLE layoffs_staging2 AS
SELECT
    company,
    location,
    industry,
    total_laid_off,
    percentage_laid_off,
    `date`,
    stage,
    country,
    funds_raised_millions,
    ROW_NUMBER() OVER (
        PARTITION BY
            company,
            location,
            industry,
            total_laid_off,
            percentage_laid_off,
            `date`,
            stage,
            country,
            funds_raised_millions
        ORDER BY company
    ) AS row_num
FROM layoffs_staging;

-- Step 4: Remove duplicate copies, retaining one row per exact duplicate group.
DELETE FROM layoffs_staging2
WHERE row_num > 1;

-- Step 5: Standardize text fields.
UPDATE layoffs_staging2
SET company = TRIM(company);

UPDATE layoffs_staging2
SET industry = 'Crypto'
WHERE industry LIKE 'crypto%';

UPDATE layoffs_staging2
SET country = TRIM(TRAILING '.' FROM country);

-- Step 6: Standardize known missing industry values.
UPDATE layoffs_staging2
SET industry = 'Travel'
WHERE company = 'Airbnb'
  AND (industry = '' OR industry IS NULL);

UPDATE layoffs_staging2
SET industry = 'Transportation'
WHERE company = 'Carvana'
  AND (industry = '' OR industry IS NULL);

UPDATE layoffs_staging2
SET industry = 'Consumer'
WHERE company = 'Juul'
  AND (industry = '' OR industry IS NULL);

-- Step 7: Convert the date text into a DATE value.
-- Source CSV dates are expected in MM/DD/YYYY format.
UPDATE layoffs_staging2
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y')
WHERE `date` IS NOT NULL
  AND `date` <> '';

ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;

-- Step 8: Remove records with no layoff count AND no layoff percentage.
DELETE FROM layoffs_staging2
WHERE total_laid_off IS NULL
  AND percentage_laid_off IS NULL;

-- Step 9: Remove the temporary row number column.
ALTER TABLE layoffs_staging2
DROP COLUMN row_num;

-- Step 10: Final validation.
SELECT
    COUNT(*) AS cleaned_record_count,
    SUM(total_laid_off) AS recorded_layoffs,
    MIN(`date`) AS earliest_date,
    MAX(`date`) AS latest_date
FROM layoffs_staging2;

-- Check for any remaining exact duplicate rows.
SELECT
    company,
    location,
    industry,
    total_laid_off,
    percentage_laid_off,
    `date`,
    stage,
    country,
    funds_raised_millions,
    COUNT(*) AS duplicate_count
FROM layoffs_staging2
GROUP BY
    company,
    location,
    industry,
    total_laid_off,
    percentage_laid_off,
    `date`,
    stage,
    country,
    funds_raised_millions
HAVING COUNT(*) > 1;

-- Check records still missing both layoff measures (expected: zero).
SELECT COUNT(*) AS records_missing_both_layoff_measures
FROM layoffs_staging2
WHERE total_laid_off IS NULL
  AND percentage_laid_off IS NULL;
