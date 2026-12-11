/*
Project: Global Layoffs Exploratory Data Analysis (EDA)
Tool: MySQL
Prerequisite: Run world_layoffs_data_cleaning.sql first to generate layoffs_stagging2.
Description: Analyzes layoff trends by company, industry, country, and time period using aggregations, rolling totals, and dense ranking.
*/

-- Exploratory Data Analysis

SELECT *
FROM layoffs_staging2;

-- Looking for the company that had the maximum layoffs.
SELECT company, MAX(total_laid_off)
FROM layoffs_staging2
GROUP BY company
ORDER BY MAX(total_laid_off) DESC
LIMIT 1;

-- Looking for companies that completly went under.
SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = 1;

-- Looking for the company with the most layoffs.
SELECT company, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC;

-- looking for the date range.
SELECT MIN(`date`), MAX(`date`)
FROM layoffs_staging2;

-- looking for the industry that got the most layoffs.
SELECT industry, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY industry
ORDER BY 2 DESC;

-- looking for the country that got the most layoffs.
SELECT country, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY country
ORDER BY 2 DESC;

-- looking for the year with the most layoffs.
SELECT YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY YEAR(`date`)
ORDER BY 2 DESC;

-- monthly sum of layoffs in ascending order
SELECT SUBSTRING(`date`, 1, 7) AS `MONTH`, SUM(total_laid_off)
FROM layoffs_staging2
WHERE SUBSTRING(`date`, 1, 7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC;


-- monthly layoff rolling total using a window function.
WITH Rolling_Total AS
(
SELECT SUBSTRING(`date`, 1, 7) AS `MONTH`, SUM(total_laid_off) AS total_off
FROM layoffs_staging2
WHERE SUBSTRING(`date`, 1, 7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC
)
SELECT `MONTH`, total_off, SUM(total_off) OVER(ORDER BY `MONTH`) AS rolling_total
FROM Rolling_Total;

-- Looking for the top 5 companies with the most layoffs by year using 2 CTEs.
WITH Company_Year (company, years, total_laid_off) AS
(
SELECT company, YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company, YEAR(`date`)
), Company_Year_Rank AS
(
SELECT *, DENSE_RANK() OVER(PARTITION BY years ORDER BY total_laid_off DESC) AS ranking
FROM Company_Year
WHERE years IS NOT NULL
)
SELECT *
FROM Company_Year_Rank
WHERE ranking <= 5;