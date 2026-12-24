# Jupyter Projects (Python)

Four analysis notebooks in this folder, plus the flagship ETL pipeline notebook at the repository root.

| Project | Focus | Stack | Notebook |
|---|---|---|---|
| **Customer Shopping Trends ETL** | Data engineering: pipeline, star schema, data quality | pandas, SQLite, SQLAlchemy, Matplotlib | [`../Customer_Shopping_Trends_.ipynb`](../Customer_Shopping_Trends_.ipynb) |
| Chicago Socioeconomic & Crime Analysis | SQL analysis inside Python | pandas, SQLite, `ipython-sql`, Seaborn | [`Chicago Urban Analysis.ipynb`](Chicago%20Urban%20Analysis.ipynb) |
| Stock Market EDA (Tesla vs GameStop) | Data acquisition and time-series EDA | yfinance, requests, BeautifulSoup, Plotly | [`Exploratory-Data-Analysis-of-Stock-Market Trends.ipynb`](Exploratory-Data-Analysis-of-Stock-Market%20Trends.ipynb) |
| Used Cars Data Wrangling | Data cleaning and feature engineering | pandas, NumPy, Seaborn | [`Data Wrangling Used Cars Pricing.ipynb`](Data%20Wrangling%20Used%20Cars%20Pricing.ipynb) |
| Medicaid Coverage Analysis | Exploratory analysis of public-health estimates | pandas, Matplotlib, Seaborn | [`Medicaid_Coverage_Analysis_(Python).ipynb`](Medicaid_Coverage_Analysis_(Python).ipynb) |

---

## Customer Shopping Trends: ETL to a Star Schema (repo root)

A repeatable pipeline that takes a raw CSV export to a queryable warehouse and a report.

1. **Extract:** pulls two Google Sheets CSV exports with `pandas.read_csv` (3,900 rows each).
2. **Profile:** reusable `profile()` function reports shape, duplicates, nulls and dtypes.
3. **Transform:** `clean()` standardizes column names, drops duplicate customers, coerces types, trims strings and applies range rules (amount 1-500, rating 1-5, age 18-100); `add_features()` derives `age_group`, `revenue_band` and `rating_sentiment`.
4. **Load:** builds a **SQLite star schema** with explicit DDL: `fact_purchase` plus `dim_customer` (3,900 rows), `dim_item` (1,823), `dim_location` (50) and `dim_payment` (36), with surrogate keys, `UNIQUE` constraints and foreign keys, and a `stg_shopping` staging copy. Tables are truncated and keys reset before each load, so **re-running gives the same result**. Fact rows are populated by joining on business keys to look up surrogate keys.
5. **Validate:** SQL data-quality checks reconcile staging rows to fact rows (3,900 = 3,900), test for invalid amounts and ratings (0 and 0) and look for orphaned fact rows (0), then write `outputs/data_quality_report.csv`.
6. **Serve:** four analytic **views** (`vw_revenue_by_category`, `vw_customer_segments`, `vw_seasonal_trends`, `vw_subscription_impact`), CSV extracts for each query and a four-panel PNG dashboard, all zipped for download.

**Findings (total revenue $233,081):**
- Clothing is 45% of revenue ($104.3K), then Accessories ($74.2K), Footwear ($36.1K) and Outerwear ($18.5K); average order value is about $60 in every category.
- Non-subscribers account for 73% of transactions and revenue; average order value is nearly identical for subscribers ($59.49) and non-subscribers ($59.87).
- 43% of orders used a promo code, with no uplift in order value ($59.28 vs $60.13 without).
- Men aged 35-64 are the largest spending segment.
- Shipping type has little effect: revenue and average rating (3.71-3.82) are similar across all six options.

---

## Chicago Socioeconomic & Crime Analysis *(IBM coursework)*

- Loaded three public datasets (Census, Public Schools, Crime) from URLs into pandas, then wrote them to a **SQLite database** (`FinalDB.db`) with `DataFrame.to_sql`.
- Queried the database with SQL through the `%sql` magic: threshold filters, `LIKE` pattern searches, `GROUP BY` averages and ordered top-N lists.
- Findings: four community areas have per-capita income under $11K (Riverdale $8,201, South Lawndale, Fuller Park, West Garfield Park); Riverdale, Fuller Park and Englewood have the highest poverty rates; average school safety score rises from 14.1 ("Very Weak") to 92.7 ("Very Strong") across the rating tiers.
- Charts of the top crime types and the 10 highest-poverty communities (Seaborn).
- Scope note: the crime table holds 533 records, so this is descriptive exploration, not a statistical test of hardship vs crime.

## Exploratory Data Analysis of Stock Market Trends *(IBM coursework)*

- Combined two acquisition methods: **API** (`yfinance` daily prices for TSLA and GME) and **web scraping** (`requests` + BeautifulSoup for quarterly revenue tables).
- Cleaned scraped financials (removed currency symbols and commas, dropped empty rows, parsed dates).
- Built a reusable `make_graph()` helper with Plotly/Matplotlib to plot price against revenue for each company.
- Conclusion: Tesla's price tracks revenue growth (fundamentals), while GameStop's spike is better explained by market sentiment and events.

## Data Wrangling: Used Cars Pricing *(IBM coursework)*

- Replaced `?` placeholders with `NaN`; dropped rows missing the target (`price`).
- **Imputation:** mean for numeric columns (`bore`, `stroke`, `horsepower`, `peak-rpm`, `normalized-losses`) and most-frequent value for the categorical `num-of-doors`.
- **Type correction** with `astype`; **unit conversion** from mpg to L/100km (`235 / mpg`).
- **Normalization** of `length` and `height` by their maximum values.
- **Binning:** `pd.cut` into Low / Medium / High `horsepower-binned`.
- **One-hot encoding** of fuel type with `pd.get_dummies`.
- Exploratory visuals (box plot, scatter, bar charts) and export of a clean CSV for modeling.

## Medicaid Coverage Analysis

- Explored 1,944 survey estimates on Medicaid coverage among people under 65 (22 columns, years 1984-2019; groupings include total, demographic and geographic characteristics).
- Inspected structure, nulls and duplicates, then built pivot tables of average estimate by classification and year.
- Visuals: trend lines by classification, top-10 bar chart, classification-by-year heatmap, pair plot and a grouped summary table (mean, min, max, count by year and subgroup).
- Requires `Medicaid_coverage_2025.csv`, which is not stored in this repo.

---

## Skills Demonstrated

**Data engineering:** ETL design · dimensional modeling · surrogate keys · staging tables · idempotent loads · data-quality and referential-integrity checks · SQL views · API and web-scraping ingestion · export of reusable artifacts

**Data analysis:** data cleaning and imputation · feature engineering · normalization and binning · encoding · exploratory analysis · SQL-in-Python · statistical and visual storytelling
