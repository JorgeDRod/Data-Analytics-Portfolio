# Global Tech Layoffs — End-to-End SQL Data Cleaning & Exploratory Analysis

## Project Overview
An end-to-end MySQL analysis of global workforce layoffs (`world_layoffs`). The project transforms messy, raw layoff records into a standardized table and queries the cleaned dataset to uncover high-impact companies, affected industries, geographic concentration, and multi-year layoff trends.

---

## Repository Contents
1. **`world_layoffs_data_cleaning.sql`** — Deduplicates records, standardizes text and date types, imputes missing industry values, and removes unusable nulls into `layoffs_staging2`.
2. **`world_layoffs_eda.sql`** — Queries `layoffs_staging2` to evaluate layoff volume across companies, sectors, countries, and rolling monthly timelines.

---

## Phase 1: Data Cleaning (`world_layoffs_data_cleaning.sql`)
- **Staging Pipeline:** Built `layoffs_staging` and `layoffs_staging2` to protect raw source data during transformations.
- **Deduplication:** Flagged and deleted duplicate entries using `ROW_NUMBER() OVER(PARTITION BY ...)` inside a Common Table Expression (CTE).
- **Standardization:** Trimmed whitespace (`TRIM()`), unified inconsistent industry names (`Crypto`), stripped trailing punctuation from countries (`United States.`), and converted string dates into `DATE` format (`STR_TO_DATE()` + `ALTER TABLE`).
- **Null Imputation & Filtering:** Backfilled missing `industry` values via self-joins on matching company records and dropped rows missing both `total_laid_off` and `percentage_laid_off`.

---

## Phase 2: Exploratory Data Analysis (`world_layoffs_eda.sql`)
- **Company & Closure Impact:** Identified single-event peak layoffs (`MAX(total_laid_off)`), cumulative layoffs per company (`SUM()`), and companies that experienced 100% workforce reductions (`percentage_laid_off = 1`).
- **Sector & Geographic Breakdown:** Ranked total layoffs by `industry` and `country` to pinpoint the hardest-hit markets.
- **Time-Series & Rolling Totals:** Extracted monthly layoff totals (`SUBSTRING(date, 1, 7)`) and calculated cumulative month-over-month layoffs using a window sum (`SUM(total_off) OVER(ORDER BY MONTH)`).
- **Annual Top-5 Leaderboard:** Chained multiple CTEs with `DENSE_RANK() OVER(PARTITION BY years ORDER BY total_laid_off DESC)` to rank the top 5 companies with the largest layoffs each year.

---

## Key SQL Skills Demonstrated
- **Window Functions:** `ROW_NUMBER()`, `DENSE_RANK()`, running `SUM() OVER()`
- **Multi-CTE Pipelines:** Chained `WITH` clauses for ranking and time-series aggregation
- **Joins & Data Manipulation:** Self-joins, `UPDATE`, `DELETE`, `INSERT INTO`
- **Schema & Type Management:** `CREATE TABLE`, `ALTER TABLE`, `STR_TO_DATE()`, `SUBSTRING()`
