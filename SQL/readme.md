# SQL Projects

Four SQL projects covering **database design** (data engineering) and **analytical querying** (data analysis). Scripts use two dialects, noted per project.

| Project | Dialect | Focus | Script |
|---|---|---|---|
| HR Database Schema | MySQL 8 | Schema design, integrity, performance, views | [`HR_Database_Script.sql`](HR_Database_Script.sql) |
| US Obesity by State | SQLite | Aggregation, ranking, bucketing | [`Obesitysql.sql`](Obesitysql.sql) |
| WHO COVID-19 Vaccination Data | SQLite | Regional rollups, top-N, NULL handling | [`covid-19 vaccine.sql`](covid-19%20vaccine.sql) |
| Pet Store Table Lifecycle | MySQL | DDL / DML fundamentals | [`PatSale.sql`](PatSale.sql) |

---

## 1. HR Database Schema (Data Engineering)

**What it is:** A normalized relational model for HR data, built from scratch, with the integrity rules and views an analytics team needs downstream.

**Schema:** `locations`, `jobs`, `departments`, `employees`, `job_history`

| Concern | How it is handled |
|---|---|
| **Keys** | `AUTO_INCREMENT` surrogate primary keys; composite key `(employee_id, start_date)` on `job_history` |
| **Referential integrity** | 8 foreign keys, including two **self/circular references** (`employees.manager_id` to `employees`; `departments.manager_id` to `employees`) |
| **Data validation** | `CHECK (min_salary <= max_salary)`, `CHECK (gender IN ('M','F','O'))`, `CHECK (end_date IS NULL OR end_date >= start_date)` |
| **Uniqueness** | `UNIQUE` on `ssn`, `email`, `job_title`, `department_name` |
| **Performance** | Four indexes on foreign-key columns used in joins (`idx_emp_job_id`, `idx_emp_dept_id`, `idx_emp_manager_id`, `idx_dept_location_id`) |
| **Repeatable builds** | `DROP TABLE IF EXISTS` in dependency order with `FOREIGN_KEY_CHECKS` toggled, so the script can be re-run safely |
| **Analytics layer** | Two views (below) |

**Views**

- `view_employee_details`: joins employees, jobs, departments and locations and **self-joins** employees to attach the manager's name. Derives `tenure_years` and `salary_range_utilization` (where the salary sits inside the job's pay band).
- `view_department_salary_summary`: headcount, average, minimum and maximum salary per department.

**Sample data:** [`HR/`](HR) holds MySQL Workbench dumps of a small sample HR dataset (10 employees, 10 jobs, 10 job-history rows, 3 departments, 3 locations). It uses its own, simpler column layout (`EMP_ID`, `DEP_ID`, ...), separate from the schema in `HR_Database_Script.sql`. Load each into its own database; do not mix them.

**Run it:**
```bash
mysql -u <user> -p <database> < HR_Database_Script.sql
```

---

## 2. US Obesity by State (Data Analysis)

**Table:** `[national obesity by state]` (one row per US state: `NAME`, `Obesity`, `Shape__Area`). The source CSV is not included in this repo; load it into SQLite under that table name to run the script.

**Techniques demonstrated**

- Summary statistics in one query: `COUNT`, `ROUND(AVG())`, `MAX`, `MIN`
- **Window function** ranking: `RANK() OVER (ORDER BY Obesity DESC)`
- Top-5 and bottom-5 states with `ORDER BY ... LIMIT`
- **Median** via `LIMIT 1 OFFSET (SELECT COUNT(*)/2 ...)` subquery
- **`CASE` bucketing** into High / Moderate / Low tiers, then `GROUP BY` on the bucket to count states per tier
- Filtered counts (`WHERE Obesity > 30`) and a type-cast on `Shape__Area` to find the largest state and its rate

---

## 3. WHO COVID-19 Vaccination Data (Data Analysis)

**Table:** `"vaccination-data"` (one row per country: total vaccinations, per-100 rates, booster doses, vaccine types, WHO region, last-updated date). The source CSV is not included in this repo.

**Techniques demonstrated**

- Top-N countries by total vaccinations, vaccination rate per 100 and booster doses
- Regional rollups with `GROUP BY WHO_REGION`: `SUM`, `AVG`, `COUNT(DISTINCT COUNTRY)`
- **NULL handling** (`IS NOT NULL`) before ranking so missing values do not distort results
- Finding countries with zero boosters (`WHERE ... = 0`)
- Aliasing with quoted and bracketed identifiers for readable output columns
- Recency checks using `ORDER BY DATE_UPDATED DESC`
- **CTEs and window functions:** top 3 countries per WHO region with `RANK() OVER (PARTITION BY WHO_REGION ...)`; each country's share of its region via `SUM() OVER (PARTITION BY ...)`; countries above their own region's average rate using two chained CTEs and a join
- **A reporting view:** `vw_region_vaccination_summary` (one row per region) for reuse in BI tools

The table has one row per country (no daily history), so the script does not compute rolling totals over time.

---

## 4. Pet Store Table Lifecycle (Fundamentals)

Walks through the full lifecycle of two related tables (`PETSALE`, `PET`).

- **DDL:** `CREATE TABLE`, `ALTER TABLE ... ADD COLUMN`, `DROP COLUMN`, `CHANGE COLUMN` (rename and retype), `TRUNCATE TABLE`, `DROP TABLE`
- **DML:** multi-row `INSERT`, `UPDATE ... JOIN`
- Re-runnable: `DROP TABLE IF EXISTS` at the top; labeled `SELECT` checkpoints after each change

---

## SQL Skills Index

`SELECT / WHERE / ORDER BY / LIMIT` · `GROUP BY` · aggregates · `JOIN` (inner, left, self) · subqueries · CTEs (`WITH`, chained) · window functions (`RANK()`, `SUM() OVER (PARTITION BY ...)`) · `CASE` · `CAST` · views · constraints (`PK`, `FK`, `UNIQUE`, `CHECK`) · indexes · DDL / DML · MySQL and SQLite dialects

A larger SQL-based pipeline (staging table, star schema, data-quality queries and analytic views) lives in [`../Customer_Shopping_Trends_.ipynb`](../Customer_Shopping_Trends_.ipynb).
