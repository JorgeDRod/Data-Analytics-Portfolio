# Global Tech Layoffs — SQL Data Cleaning Project

## Project Overview
This project transforms a raw, unstandardized dataset of global company layoffs (`world_layoffs`) into a clean, analysis-ready table using **MySQL**. Raw operational data often contains duplicate entries, inconsistent text formatting, incorrect data types, and missing values that skew downstream reporting.

## Data Cleaning Workflow

1. **Staging Environment Setup**
   - Created `layoffs_staging` and `layoffs_staging2` tables to preserve the integrity of the raw `layoffs` table throughout the transformation pipeline.

2. **Duplicate Removal**
   - Used a Common Table Expression (CTE) paired with `ROW_NUMBER() OVER(PARTITION BY ...)` across all columns to flag exact duplicate records (`row_num > 1`) and safely purged them from the staging table.

3. **Data Standardization**
   - **Company Names:** Removed leading and trailing whitespace using `TRIM()`.
   - **Industry Labels:** Consolidated inconsistent variations (e.g., `Crypto`, `Crypto Currency`, `CryptoCurrency`) into a single `Crypto` category.
   - **Country Names:** Stripped trailing punctuation (`United States.`) using `TRIM(TRAILING '.' FROM country)`.
   - **Date Formatting:** Converted text-formatted dates (`%m/%d/%Y`) into proper SQL `DATE` types using `STR_TO_DATE()` and `ALTER TABLE ... MODIFY COLUMN`.

4. **Handling Null & Blank Values**
   - Converted empty strings (`''`) in the `industry` column to `NULL` for consistent querying.
   - Populated missing `industry` values (such as Airbnb) using a self-join (`JOIN layoffs_staging2 t1 ON t1.company = t2.company`) to reference complete records from the same company.
   - Removed rows where both `total_laid_off` and `percentage_laid_off` were `NULL`, as they contained no measurable layoff metrics for analysis.

5. **Schema Cleanup**
   - Dropped the temporary helper column (`row_num`) via `ALTER TABLE ... DROP COLUMN` to finalize the clean dataset.

## Key SQL Skills Demonstrated
- **Window Functions:** `ROW_NUMBER()`, `PARTITION BY`
- **CTEs & Subqueries:** `WITH` clauses for duplicate detection
- **Joins:** Self-joins for missing-value imputation
- **DDL & DML Operations:** `CREATE TABLE`, `ALTER TABLE`, `INSERT INTO`, `UPDATE`, `DELETE`
- **String & Date Functions:** `TRIM()`, `STR_TO_DATE()`, `LIKE`

## Files in This Repository
- `world_layoffs_data_cleaning.sql` — Complete, commented MySQL data cleaning script.
