# Abenezer Bekele | Data Analyst & Data Engineer Portfolio

I turn raw data into reliable, analysis-ready datasets and clear business answers. This repository holds my project work across **SQL, Python, R, Excel and Power BI**, covering both sides of the job:

- **Analytics:** cleaning, exploratory analysis, KPI dashboards, statistical modeling, storytelling.
- **Data engineering:** dimensional modeling, ETL/ELT pipelines, data-quality checks, schema design with constraints, indexes and views.

> Projects marked *IBM coursework* started as guided labs in the IBM certificates listed below; the rest are independent projects.

---

## Education & Certifications

*   **B.S. in Computer Science and Information Systems**, University of Wisconsin - River Falls (Dec 2024)
*   **IBM Data Science Professional Certificate**
*   **IBM Data Analysis with Python**
*   **IBM Data Visualization with Python**
*   **IBM Data Analysis Fundamentals Certificate**
*   **IBM Databases and SQL for Data Science with Python**

---

## Technical Skills

| Area | Tools |
|---|---|
| **Languages** | Python, SQL (SQLite and MySQL dialects), R, DAX |
| **Data analysis** | pandas, NumPy, tidyverse (dplyr, ggplot2, lubridate, janitor), statistical summaries, feature engineering |
| **Machine learning** | scikit-learn (pipelines, `GridSearchCV`, logistic regression, decision trees, random forest, SVM, K-fold CV), PCA |
| **Visualization & BI** | Power BI (DAX, Power Query), Excel dashboards (PivotTables, slicers), Matplotlib, Seaborn, Plotly, ggplot2 |
| **Data engineering** | Star-schema modeling, Python + SQL ETL, staging and idempotent reloads, data-quality and referential-integrity checks, `PRIMARY/FOREIGN KEY` and `CHECK` constraints, indexes, views, web scraping and API ingestion (`requests`, BeautifulSoup, `yfinance`) |
| **Databases** | SQLite, MySQL; joins (including self-join), subqueries, CTEs, window functions (`RANK()`, `SUM() OVER`), `CASE`, aggregation, views, DDL/DML |
| **Workflow** | Jupyter / Colab, Git, GitHub |

---

## Featured Projects

| # | Project | Stack | Shows | Best for |
|---|---|---|---|---|
| 1 | [**Customer Shopping Trends ETL pipeline**](Customer_Shopping_Trends_.ipynb) | Python, pandas, SQLite, SQL | Extract, clean, load into a star schema, data-quality gates, analytic views | Data engineer / analyst |
| 2 | [**Plant Co. Sales Dashboard**](Power%20BI/Readme.md) | Power BI, DAX, Power Query | Star-schema model, YTD vs PYTD time intelligence, dynamic metric selector | Analyst / BI |
| 3 | [**HR Database Design**](SQL/HR_Database_Script.sql) | MySQL | Normalized 5-table schema, constraints, indexes, analytical views | Data engineer |
| 4 | [**Coffee Shop Sales Dashboard**](excel/Coffee%20Shop%20Sales.xlsx) | Excel | 149K-row dataset, 5 PivotTables, slicer-driven dashboard | Analyst |

---

## All Projects

### 📂 [Python / Jupyter](jupyter/readme.md)

*   [**Customer Shopping Trends: ETL to Star Schema**](Customer_Shopping_Trends_.ipynb): Cleaned 3,900 purchase records, loaded a SQLite star schema (1 fact + 4 dimensions), ran automated data-quality checks (0 invalid amounts, 0 invalid ratings, 0 orphan keys) and built four analytic views.
*   [**Chicago Socioeconomic & Crime Analysis (SQL in Python)**](jupyter/Chicago%20Urban%20Analysis.ipynb) *(IBM coursework)*: Loaded three public datasets (census, schools, crime) into SQLite with pandas and explored them with SQL (filtering, aggregation, ranking) and Seaborn charts.
*   [**Stock Market EDA: Tesla vs. GameStop**](jupyter/Exploratory-Data-Analysis-of-Stock-Market%20Trends.ipynb) *(IBM coursework)*: Combined `yfinance` price history with revenue scraped from the web (BeautifulSoup) and compared fundamentals against sentiment-driven price moves.
*   [**Used Cars Data Wrangling**](jupyter/Data%20Wrangling%20Used%20Cars%20Pricing.ipynb) *(IBM coursework)*: Full cleaning and feature-engineering pipeline in pandas: placeholder handling, mean/mode imputation, unit conversion, normalization, binning, one-hot encoding, export of a clean CSV.
*   [**Medicaid Coverage Analysis**](jupyter/Medicaid_Coverage_Analysis_(Python).ipynb): Explored 1,944 survey estimates (1984-2019) with pivot tables, heatmaps and grouped summaries.

### 📂 [Data Lab (Machine Learning)](Data%20Lab/readme.md)

*   [**Titanic Survival Prediction**](Data%20Lab/Titanic_Survival_Prediction.ipynb): `ColumnTransformer` + `Pipeline`, stratified `GridSearchCV`; Random Forest vs Logistic Regression (82% test accuracy on 179 held-out passengers).
*   [**Drug Classification, Decision Tree**](Data%20Lab/drug_decision_tree.ipynb) *(IBM coursework)*: 98.3% test accuracy; depth trade-off experiment and extracted decision rules.
*   [**Customer Churn, Logistic Regression**](Data%20Lab/Customer_Churn_Logistic_Regression.ipynb) *(IBM coursework)*: Log loss 0.548 with coefficient-based interpretation; honest evaluation of low churn recall.
*   [**Credit Card Fraud Detection**](Data%20Lab/credit_card_fraud_detection.ipynb): Class-imbalance handling for Decision Tree vs SVM (saved run uses a synthetic stand-in dataset; see note in the folder README).
*   [**PCA Analysis**](Data%20Lab/PCA_Analysis_Abenezer_Y_Bekele.ipynb) *(IBM coursework)*: Variance structure, scree/cumulative variance, 2-D projection (95.8% of Iris variance in 2 components).

### 📂 [SQL](SQL/readme.md)

*   [**HR Database Schema**](SQL/HR_Database_Script.sql): Five related tables with primary/foreign keys, `UNIQUE` and `CHECK` constraints, four indexes, and two analytical views (`view_employee_details`, `view_department_salary_summary`).
*   [**US Obesity by State**](SQL/Obesitysql.sql): Aggregates, `RANK() OVER`, top/bottom-N, median via subquery, `CASE` bucketing and `GROUP BY` on the bucket.
*   [**WHO COVID-19 Vaccination Data**](SQL/covid-19%20vaccine.sql): Country and region rollups, NULL handling, top-N rankings, plus CTEs, `RANK()` / `SUM() OVER (PARTITION BY ...)` window functions and a reporting view.
*   [**Pet Store Table Lifecycle**](SQL/PatSale.sql): `CREATE`, `INSERT`, `ALTER` (add/drop/rename column), `UPDATE ... JOIN`, `TRUNCATE`, `DROP`.

### 📂 [R](R%20code/Readme.md)

*   [**Washington State Art Collection**](R%20code/Washington_Art%20(%20R%20code).R): Cleaned and analyzed 5,057 artwork records with the tidyverse: de-duplication, year extraction with `stringr`, grouped summaries and `ggplot2` charts.
*   [**Minneapolis Rental Licenses**](R%20code/rentalLicenses.R): Date feature engineering with `lubridate` (license duration, year/month/weekday) and time-series and community-level charts.

### 📂 [Excel](excel/README.md)

*   [**Coffee Shop Sales Dashboard**](excel/Coffee%20Shop%20Sales.xlsx): 149,116 transactions (Jan-Jun 2023, 3 stores), 5 PivotTables, 6 charts and a slicer on a single dashboard sheet.
*   [**Bike Sales Dashboard**](excel/BikeSales.xlsx): 1,000 customer records, 4 PivotTables, 7 charts and slicers analyzing who buys bikes.
*   [**Vehicle Management**](excel/vehicle%20management.xlsx): 71-vehicle fleet analyzed with AutoFilter, Subtotals, multi-key sorting and PivotTables.

### 📂 [Power BI](Power%20BI/Readme.md)

*   [**Plant Co. Sales Performance Dashboard**](Power%20BI/Readme.md): Star-schema model, DAX time intelligence (`TOTALYTD`, `SAMEPERIODLASTYEAR`) and a `SWITCH`-driven metric selector over 2022-2024 data.

---

## Repository Layout

```
Data-Analyst/
├── Customer_Shopping_Trends_.ipynb   # ETL pipeline: raw data -> SQLite star schema
├── Power BI/                         # .pbix dashboard + write-up
├── SQL/                              # HR schema, obesity, COVID vaccination, pet store scripts
│   └── HR/                           # MySQL dump of the sample HR dataset
├── excel/                            # three Excel workbooks + write-up
├── R code/                           # two tidyverse analyses + data
├── jupyter/                          # Python analysis notebooks
└── Data Lab/                         # machine-learning notebooks
```

## Running the Notebooks

Most notebooks download their data from a public URL, so they run in Google Colab or a local Jupyter environment with:

```bash
pip install pandas numpy matplotlib seaborn scikit-learn sqlalchemy yfinance beautifulsoup4 requests plotly ipython-sql
```

Exceptions: `credit_card_fraud_detection.ipynb` falls back to synthetic data unless `creditcard.csv` is placed next to it, and `Medicaid_Coverage_Analysis_(Python).ipynb` expects `Medicaid_coverage_2025.csv` (not included in this repo).

---

## Contact

*   **LinkedIn:** [linkedin.com/in/abenezer-bekele](https://www.linkedin.com/in/abenezer-bekele/)
*   **Email:** [abenezerYbekele@gmail.com](mailto:abenezerYbekele@gmail.com)
