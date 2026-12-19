# Global Layoffs Dataset — Exploratory Analysis

## Executive summary

This analysis examines reported company layoffs from March 2020 to March 2023. The cleaned dataset contains **1,995 records** and **383,659 recorded layoffs**. The largest annual total occurred in **2022 (160,661)**, while the United States accounted for **256,559** recorded layoffs. Consumer, Retail and Other were the three industries with the highest cumulative totals. Amazon had the highest company-level cumulative total, with 18,150 recorded layoffs.

These figures describe the records available in the dataset; they should not be interpreted as a complete census of global job losses.

## Dataset and validation

**Source:** `layoffs.csv`  
**Analysis environment:** MySQL 8.0+  
**Analysis table:** `layoffs_staging2`  
**Date coverage:** 11 March 2020 – 6 March 2023

The source CSV contains 2,361 rows. Reproducing the documented cleaning sequence produces 1,995 records:

| Validation measure | Raw CSV | Cleaned dataset |
|---|---:|---:|
| Records | 2,361 | 1,995 |
| Sum of recorded layoffs | 386,379 | 383,659 |
| Earliest date | 2020-03-11 | 2020-03-11 |
| Latest date | 2023-03-06 | 2023-03-06 |

The reduction of 366 rows consists of **5 exact duplicate rows** and **361 rows with neither a layoff count nor a layoff percentage**. The five duplicate rows account for the 2,720 difference between the raw and cleaned sums. Removing rows without either layoff measure does not reduce the sum of `total_laid_off`, because those rows contain no numeric layoff count.

The cleaned dataset contains 1,617 records with a known layoff count and 378 records where the layoff count is unavailable. Missing values are therefore material to the interpretation of all aggregate results.

## Key findings

### 1. Annual distribution

| Year | Recorded layoffs | Share of cleaned total |
|---:|---:|---:|
| 2020 | 80,998 | 21.1% |
| 2021 | 15,823 | 4.1% |
| 2022 | 160,661 | 41.9% |
| 2023* | 125,677 | 32.8% |

*2023 covers January through 6 March only.*

2022 had the highest annual total. The 2023 figure is not directly comparable with full-year totals because the dataset ends in early March 2023. The 2021 total was substantially lower than the surrounding years.

### 2. Industries with the highest cumulative totals

| Industry | Recorded layoffs |
|---|---:|
| Consumer | 45,182 |
| Retail | 43,613 |
| Other | 36,289 |
| Transportation | 33,748 |
| Finance | 28,344 |

Consumer ranked first, followed closely by Retail. The `Other` category is broad and may combine businesses that do not fit the dataset's named industry categories.

### 3. Companies with the highest cumulative totals

| Company | Recorded layoffs |
|---|---:|
| Amazon | 18,150 |
| Google | 12,000 |
| Meta | 11,000 |
| Salesforce | 10,090 |
| Microsoft | 10,000 |
| Philips | 10,000 |
| Ericsson | 8,500 |
| Uber | 7,585 |

Microsoft and Philips are tied at 10,000. A strict `LIMIT 5` query may return only one of the tied companies; the SQL uses a five-row result for a concise ranking, while this report preserves the tie.

### 4. Geographic distribution

| Country | Recorded layoffs |
|---|---:|
| United States | 256,559 |
| India | 35,993 |
| Netherlands | 17,220 |
| Sweden | 11,264 |
| Brazil | 10,391 |

The United States accounts for the largest recorded total by a wide margin. This reflects the dataset's reported records and coverage; it is not a population-adjusted comparison of national layoff rates.

### 5. Funding-stage distribution

**Total recorded layoffs**

| Funding stage | Recorded layoffs |
|---|---:|
| Post-IPO | 204,132 |
| Unknown | 40,716 |
| Acquired | 27,576 |
| Series C | 20,017 |
| Series D | 19,225 |
| Series B | 15,311 |
| Series E | 12,697 |
| Series F | 9,932 |
| Private Equity | 7,957 |
| Series H | 7,244 |

**Average layoffs per record (records with known layoff counts)**

| Funding stage | Average layoffs | Records |
|---|---:|---:|
| Post-IPO | 662.77 | 308 |
| Series J | 510.00 | 7 |
| Series I | 407.86 | 7 |
| Series H | 344.95 | 21 |
| Series G | 336.09 | 11 |
| Private Equity | 306.04 | 26 |
| Acquired | 239.79 | 115 |
| Subsidiary | 218.80 | 5 |
| Series F | 202.69 | 49 |
| Unknown | 161.57 | 252 |
| Series E | 138.01 | 92 |
| Series D | 114.43 | 168 |
| Series C | 99.09 | 202 |
| Series B | 73.26 | 209 |
| Series A | 52.09 | 109 |
| Seed | 49.58 | 33 |

Post-IPO companies account for the largest cumulative total and the highest average among the listed funding stages. The averages are calculated per record, not per company. Some stages have very small sample sizes, so their averages should be interpreted cautiously. The Unknown category combines records with blank or missing funding-stage values.

### 6. Industry leaders by year

| Year | Industry | Recorded layoffs |
|---:|---|---:|
| 2020 | Transportation | 14,656 |
| 2020 | Travel | 13,983 |
| 2020 | Finance | 8,624 |
| 2021 | Consumer | 3,600 |
| 2021 | Real Estate | 2,900 |
| 2021 | Food | 2,644 |
| 2022 | Retail | 20,914 |
| 2022 | Consumer | 19,856 |
| 2022 | Transportation | 15,227 |
| 2023* | Other | 28,512 |
| 2023* | Consumer | 15,663 |
| 2023* | Retail | 13,609 |

*2023 covers January through 6 March only.*

The leading industries changed across the period. Transportation and Travel featured prominently in 2020, while Retail, Consumer and Transportation had the highest totals in 2022. The `Other` category ranked first in the partial 2023 period.

### 7. Monthly trend

The highest monthly total was recorded in **January 2023 (84,714)**, followed by **November 2022 (53,451)** and **February 2023 (36,493)**. These peaks indicate that recorded layoffs were concentrated in a small number of months within the dataset.

The SQL `LAG()` calculation compares a month with the previous month present in the results. Where a calendar month has no qualifying records, the comparison skips that month. It should therefore be described as a change from the previous recorded month, not necessarily a strict calendar month-over-month change.

### 8. Largest single recorded event

| Company | Industry | Country | Date | Funding stage | Recorded layoffs |
|---|---|---|---|---|---:|
| Google | Consumer | United States | 2023-01-20 | Post-IPO | 12,000 |

This is the largest individual row in the dataset. It is distinct from a company's cumulative total across multiple records.

### 9. Funding data consistency

The SQL includes a company-level audit for cases where more than one funding value is recorded for the same company. The CSV contains **79 companies with multiple distinct recorded funding values**. The funding comparison therefore uses the maximum value recorded for each company as an exploratory proxy, not as a verified lifetime or current funding total.

## Methodology

The analysis is based on the cleaned records produced by the project's MySQL cleaning workflow. The exploratory SQL uses:

- Aggregations (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`) to summarize records and layoff counts.
- Grouping and filtering (`GROUP BY`, `HAVING`, `WHERE`) to compare companies, industries, countries, funding stages and time periods.
- Date functions (`YEAR`, `DATE_FORMAT`) to examine annual and monthly patterns.
- Common table expressions (CTEs) to structure multi-step analysis.
- Window functions (`DENSE_RANK`, `LAG`) to rank categories and compare monthly totals.
- Null handling (`COALESCE`, `NULLIF`, `TRIM`) to make missing category labels visible in grouped results.

The accompanying SQL file contains the query definitions, including raw-versus-cleaned reconciliation and checks for remaining exact duplicates and missing layoff measures.

## Limitations

1. **Incomplete reporting:** The dataset contains missing layoff counts and may not capture every layoff event. Totals represent recorded values only.
2. **Unequal time coverage:** 2023 is a partial year, ending on 6 March.
3. **Record-level averages:** Average layoffs per record are not company-level averages. Companies with multiple records may contribute more than once.
4. **Industry classification:** `Other` is a broad category, and industry-level conclusions depend on the source classifications and the limited corrections applied during cleaning.
5. **Funding inconsistencies:** Multiple funding values occur for some companies. The maximum recorded value is not necessarily a reliable measure of total funding.
6. **Descriptive analysis only:** These results show distributions and associations in the dataset. They do not establish why layoffs occurred or whether funding stage, industry or geography caused them.
7. **Monthly comparison:** `LAG()` compares consecutive rows in the available monthly result, which may skip calendar months with no qualifying records.

## AI assistance disclosure

AI tools were used for selected support tasks, including reviewing and commenting on SQL, structuring the written documentation, and independently checking calculated results against the supplied CSV. AI assistance is disclosed as part of the project workflow. 


