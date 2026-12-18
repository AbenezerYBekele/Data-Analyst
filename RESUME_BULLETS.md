# Resume Bullets by Role

Every figure below comes from an output saved in this repo or was recomputed from the data files here. Pick 3-4 projects per resume and keep the order below for each role.

**Suggested order**

| Role | Lead with | Then |
|---|---|---|
| **Data Analyst** | Power BI dashboard, Coffee Shop Excel dashboard, Customer Shopping insights | SQL analysis, R, Titanic / Drug models |
| **Data Engineer** | Customer Shopping ETL pipeline, HR database schema, Power BI data model | Used Cars wrangling, Chicago SQLite load, stock API + scraping |
| **BI / Analytics Engineer** | Power BI dashboard, Customer Shopping star schema + views, HR views | Excel dashboards |

---

## Profile line (2 options)

**Data Analyst:** Data analyst with a B.S. in Computer Science and Information Systems and the IBM Data Science Professional Certificate. I use SQL, Python, R, Excel and Power BI to clean data, build dashboards and turn results into clear recommendations.

**Data Engineer:** Data professional with a B.S. in Computer Science and Information Systems who builds reliable data flows: Python and SQL ETL, star-schema modeling, data-quality checks and constraint-driven database design, with Power BI and Excel for the reporting layer.

---

## Customer Shopping Trends: ETL Pipeline *(Python, pandas, SQLite, SQL)*

**Data Engineer**
- Built a Python and SQL ETL pipeline that cleans 3,900 purchase records and loads them into a SQLite **star schema** (1 fact table, 4 dimensions, staging table) using surrogate keys, unique constraints and foreign keys.
- Made loads **idempotent** by truncating tables and resetting key counters before each run, so the pipeline can be re-executed safely.
- Added automated **data-quality gates**: staging-to-fact row reconciliation (3,900 = 3,900), range validation on amounts and ratings, and an orphan-key check, all passing with 0 defects, and exported a quality report to CSV.
- Published four analytic **SQL views** and automated export of query results and a chart dashboard for downstream consumers.

**Data Analyst**
- Analyzed $233K of retail purchases: found Clothing drives 45% of revenue, non-subscribers produce 73% of revenue, and promo codes (used on 43% of orders) did not raise average order value ($59.28 vs $60.13).
- Segmented customers by age group and gender (35-64 year-old men are the top-spending segment) and tested shipping-type effects (no meaningful difference in revenue or rating).

---

## Plant Co. Sales Dashboard *(Power BI, DAX, Power Query)*

**Data Analyst / BI**
- Designed an interactive Power BI report over 2,440 transactions, 948 accounts and 1,000 products across 50 countries (2022-2024), comparing YTD vs PYTD Sales, Gross Profit and Quantity.
- Wrote DAX time-intelligence measures (`TOTALYTD`, `SAMEPERIODLASTYEAR`) and a `SWITCH`/`SELECTEDVALUE` metric selector so one page serves three KPIs with dynamic titles.
- Diagnosed the $265K full-year 2023 gross-profit decline as price and mix pressure (volume up 17.1K units while revenue per unit fell 6.7%), with China the largest contributor (about -$405K).

**Data Engineer / Analytics Engineer**
- Modeled the data as a star schema (fact, account and product dimensions, date table, disconnected selector table) and organized all measures into a governed `_Measures` table with display folders.
- Prepared sources in Power Query: enforced data types, removed duplicate accounts on a business key and standardized column names.

---

## HR Database Schema *(MySQL)*

**Data Engineer**
- Designed a normalized 5-table HR database (employees, jobs, departments, locations, job history) with 8 foreign keys, including self-referencing manager relationships, plus `UNIQUE` and `CHECK` constraints (salary band, gender codes, date ordering) to enforce data integrity at the database level.
- Added 4 indexes on join columns and wrote a re-runnable build script (dependency-ordered drops, foreign-key checks toggled).
- Built two reporting views: an employee-detail view joining 5 tables with a manager self-join and derived tenure and salary-band utilization, and a department salary summary.

---

## Coffee Shop Sales Dashboard *(Excel)*

**Data Analyst**
- Built an interactive Excel dashboard on 149,116 transactions across 3 stores (Jan-Jun 2023) using 5 PivotTables, 6 charts and a slicer.
- Surfaced that revenue doubled from $81.7K to $166.5K between January and June, Coffee and Tea make up about 67% of the $698.8K total, and the 8:00-10:59 morning window produces the most revenue.

## Bike Sales Dashboard *(Excel)*

**Data Analyst**
- Analyzed 1,000 customer records with 4 PivotTables, 7 charts and slicers; found a 48.1% purchase rate that ranges from 58.9% (Pacific) to 43.3% (North America), and from 58.6% for 2-5 mile commuters to 29.7% for commuters over 10 miles.

## Vehicle Management *(Excel)*

**Data Analyst**
- Answered fleet-cost questions on 71 vehicles across 7 departments using AutoFilter, Subtotals, multi-key sorting and PivotTables (for example, 31 Ford vehicles; $15,577 average purchase price in Telecomm).

---

## SQL Analysis *(SQLite)*

**Data Analyst**
- Wrote SQL to rank US states by obesity rate with `RANK() OVER`, compute a median with a subquery, and bucket states into High / Moderate / Low tiers with `CASE` and `GROUP BY`.
- Aggregated WHO vaccination data by region (`SUM`, `AVG`, `COUNT(DISTINCT)`) with NULL-safe top-N rankings, and used CTEs and window functions (`RANK() OVER (PARTITION BY ...)`, partitioned `SUM`) to rank countries within regions, compute each country's share of its region and flag above-average performers; packaged the regional rollup as a reusable view.

---

## Python Analysis *(Jupyter)*

**Data Analyst / Data Engineer**
- **Chicago:** Loaded three public datasets (census, schools, crime) into SQLite with pandas and analyzed them with SQL and Seaborn: identified communities with per-capita income under $11K and compared school safety scores across rating tiers.
- **Stock EDA:** Combined the `yfinance` API with web-scraped revenue tables (`requests`, BeautifulSoup) to compare Tesla and GameStop fundamentals against price.
- **Used Cars:** Built a pandas cleaning pipeline: placeholder handling, mean and mode imputation, type fixes, unit conversion, normalization, binning and one-hot encoding, with a clean export.
- **Medicaid:** Profiled 1,944 survey estimates (1984-2019) with pivot tables, heatmaps and grouped summaries.

---

## R Analysis *(tidyverse)*

**Data Analyst**
- Cleaned and analyzed 5,057 Washington State art-collection records: de-duplicated, parsed years from messy text, and charted the collection (Sculpture and Painting make up about 64%; most dated works cluster around the early 1990s).
- Engineered date features with `lubridate` (license duration, year, month, weekday) for a Minneapolis rental-license analysis.

---

## Machine Learning *(scikit-learn)*

**Data Analyst / Data Scientist**
- **Titanic:** Built leak-free `Pipeline` / `ColumnTransformer` preprocessing and tuned Random Forest and Logistic Regression with stratified `GridSearchCV`; 82% accuracy on a 179-passenger test set.
- **Drug classification:** Decision Tree with 98.3% test accuracy and a depth experiment showing the accuracy vs. interpretability trade-off.
- **Churn:** Logistic Regression (log loss 0.548) with coefficient interpretation and an honest read of low churn recall (0.42).
- **PCA:** Reduced Iris from 4 features to 2 components while keeping 95.8% of variance.

---

## Before you send a resume: check these

1. **Credit card fraud notebook uses synthetic data in its saved run.** Describe it as "imbalanced-classification workflow" and do not quote its ROC-AUC (0.995) as real-world performance unless you re-run it on the Kaggle file.
2. **No VBA/macros exist in this repo.** `BikeSales.xlsx` is a macro-free workbook, so the old "automated reporting with VBA, improving efficiency by 30%" claim was removed, and VBA was dropped from the skills table in the README. Add it back to your resume only if you can show it elsewhere.
3. **Power BI figures** (2,440 transactions, 948 accounts, $265K, China -$405K, etc.) were re-verified against the data inside the `.pbix`. The model is now also saved as a Power BI Project (`.pbip`) where the blank `Account_id` record is removed in Power Query and the Accounts-to-Sales relationship is one-to-many and single-direction; be ready to explain why that matters (a clean star schema avoids ambiguous filter paths and many-to-many performance costs).
4. **Be ready to explain scale.** The pipeline processes 3,900 rows in SQLite. Say "designed for" and "pattern" rather than implying production volume. If you want to go further for DE roles, the natural next steps are: orchestration (Airflow or cron), incremental loads, a cloud warehouse (BigQuery, Snowflake or Redshift), dbt-style tests and a `dim_date` table.
5. **COVID SQL:** the CTE and window-function queries and the view are now in `covid-19 vaccine.sql` (syntax-tested on a stand-in table with the same columns, not on the original WHO file). The table has no daily history, so do not claim rolling totals or a two-table join.
6. **Re-run two notebooks when you have the data.** `Chicago Urban Analysis.ipynb`: the two repaired SQL cells (most crime incidents by community area; highest hardship index) have no saved output yet. `Medicaid_Coverage_Analysis_(Python).ipynb`: the date conversion was fixed and the three outputs it had corrupted were cleared; re-run top to bottom with `Medicaid_coverage_2025.csv` to regenerate the trend chart.
