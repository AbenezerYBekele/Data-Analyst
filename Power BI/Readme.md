# Plant Co. Sales Performance Dashboard

**Power BI | DAX | Power Query | Data Modeling | Time Intelligence**

An interactive Power BI dashboard that analyzes Plant Co.'s Sales, Gross Profit, and Quantity from 2022 to 2024. It compares Year-to-Date (YTD) against Previous Year-to-Date (PYTD) performance and breaks results down by month, country, product, and customer account.

<img width="640" height="360" alt="image" src="https://github.com/user-attachments/assets/ac5b0d8e-0837-4feb-bc58-135e1134a687" />
<img width="640" height="360" alt="image" src="https://github.com/user-attachments/assets/ab8a9a5c-16c3-4150-8d85-0bf530256786" />

> The screenshots show the original `.pbix`. Totals and monthly figures still hold, but the country and account breakdowns in them are wrong (see [Fixes in the current version](#fixes-in-the-current-version)).


---

## Project Summary

| | |
|---|---|
| **Objective** | Give management a single view of YTD vs. PYTD performance and show where growth or decline originates |
| **Period** | January 2022 to April 2024 |
| **Data volume** | 2,440 transactions, 948 accounts across 50 countries, 1,000 products. 312 accounts (24.5% of sales) have no customer details yet and show as "Unknown" |
| **Source** | Excel workbook (`Accounts`, `Plant_FACT`, `Plant_Hierarchy` sheets), stored here as three CSV files in [`data/`](data) |
| **Deliverable** | One-page interactive report with a dynamic metric selector |

---

## Key Findings

| Period | Gross Profit | GP % | Change vs. prior period |
|---|---|---|---|
| 2022 (full year) | $5.42M | 40.09% | n/a (first year of data) |
| 2023 (full year) | $5.15M | 39.62% | -$265.3K |
| 2024 (Jan 1 to Apr 14) | $1.40M | 39.15% | -$77.6K (vs. Jan 1 to Apr 14, 2023) |

The 2022 and 2023 rows are full-year totals (the report's year-end YTD); 2024 is a partial year because the data ends on April 14, 2024. All figures were re-verified against the model's data.

- **Indoor plants drove the 2023 decline**, with gross profit down $236.6K. Landscape fell $105.6K, while Outdoor grew $76.9K.
- **Volume held up while profit fell.** 2023 quantity rose to 555.7K units (up 17.1K) while average realized revenue per unit fell from $25.08 to $23.39 (-6.7%), so the gross profit decline points to price and product-mix pressure rather than lower demand.
- **Full-year margin slipped** from 40.09% (2022) to 39.62% (2023).
- **2024 is trending below 2023** for the same Jan 1 to Apr 14 window: gross profit -$77.6K, quantity -12.4K units, and GP% 39.15% vs 39.80%.
- **No country ranking is reported yet.** Accounts without a known country hold $242.6K of the $265.3K decline in 2023, so any ranking could change once they are filled in.

---

## Dashboard Features

- **Dynamic metric selector:** one slicer switches every KPI, chart, and title between Sales, Gross Profit, and Quantity.
- **KPI cards:** GP %, YTD, PYTD, and YTD vs. PYTD variance.
- **Treemap:** bottom 10 countries by YTD vs. PYTD variance.
- **Waterfall chart:** variance drill-down by Month, Country, and Product.
- **Combo chart:** monthly and quarterly YTD vs. PYTD by product type (Indoor, Outdoor, Landscape).
- **Scatter plot:** account profitability segmentation (GP % vs. selected metric).
- **Dynamic titles:** report and chart titles update with the selected metric and year.

---

## Data Model

Star-schema design with one fact table, two dimensions, a date table, and a disconnected selector table. Every relationship is one-to-many and filters in a single direction.

```
Dim_Accounts ──(Account_id)──> Fact_Sales <──(Product_id)── Dim_Product
                                   ^
                                   └──(Date_Time)── Dim_Date

slc_Values (disconnected)  ->  drives the metric SWITCH
_Measures                  ->  central measure table
```

| Table | Role |
|---|---|
| `Fact_Sales` | Sales, quantity, price, COGS, date, account, and product keys |
| `Dim_Accounts` | Customer, country, coordinates, address (one row per `Account_id`) |
| `Dim_Product` | Family, Group, Name hierarchy, size, and type |
| `Dim_Date` | Marked date table with Year, Quarter and Month, plus an `Inpast` flag that caps PYTD |
| `slc_Values` | Helper table for the metric selector |
| `_Measures` | Measures organized into Base, YTD, PYTD, SWITCH, and Titles folders |

---

## Selected DAX

```DAX
Gross Profit = [Sales] - [COGs]
GP%          = DIVIDE([Gross Profit], [Sales])

YTD_Sales =
VAR ReportYear = MAX(Dim_Date[Year])
RETURN
    CALCULATE(
        [Sales],
        KEEPFILTERS(Dim_Date[Year] = ReportYear)
    )

PYTD_Sales =
VAR ReportYear = MAX(Dim_Date[Year])
RETURN
    CALCULATE(
        [Sales],
        CALCULATETABLE(
            SAMEPERIODLASTYEAR(Dim_Date[Date]),
            KEEPFILTERS(Dim_Date[Year] = ReportYear)
        ),
        Dim_Date[Inpast] = TRUE()
    )

S_YTD =
SWITCH(
    [Selected Metric],
    "Sales",        [YTD_Sales],
    "Quantity",     [YTD_Quantity],
    "Gross Profit", [YTD_GrossProfit]
)
```

Inside a month or quarter these measures return that period only, not a running total, so the bars and the waterfall add up to the KPI cards.

---

## Data Preparation (Power Query)

- [`data/build_data.py`](data/build_data.py) exports the three tables to CSV and repairs the account keys, then checks that every key is unique and every sale matches an account and a product.
- Power Query loads the CSV files from one `DataSourceUrl` parameter and enforces data types.
- Standardized column names (for example, `latitude2` to `latitude`, `Produt_Type` to `Product_Type`).
- Built the `slc_Values` helper table for the metric selector.

---

## Fixes in the current version

The `.pbip` project is the corrected version. `Bi projects.pbix` is the original and still has these problems.

| Problem in the original | Effect | Fix |
|---|---|---|
| `Account_id` had been de-duplicated separately from the other `Accounts` columns | 510 of 948 accounts (60% of sales) pointed at a customer in the wrong country | Key rebuilt as `Master_id-Postal_code-Street_number`, which matches exactly for all 636 accounts that have details |
| 312 accounts have no details stored in the `.pbix` | They borrowed another customer's name and country | Shown as "Unknown" until the workbook is re-exported |
| `Dim_Accounts` to `Fact_Sales` was many-to-many in both directions | Ambiguous filtering | One-to-many, single direction |
| YTD used the sales date column and PYTD used the calendar | With no year picked, 2024 sales ($3.6M) were compared with 2022 to April 2023 ($17.2M) | Both use `Dim_Date` and the latest selected year; slicers are single-select |
| 2022 was compared with nothing | All of 2022 showed as growth | Variance is blank for the first year |
| Calendar was fixed to 2022-2024 and used a hidden auto date table | Later sales would drop out of the visuals | Calendar follows the data; auto date/time is off |
| Scatter chart had a saved zoom range | Points were cut off after switching metric or year | Zoom reset to automatic |
| No number formats; title read "Plant Co.Sales" | Dollars and units looked the same | $ or units follow the selected metric; title spacing fixed |

---

## Skills Demonstrated

**Analytics**
- DAX time intelligence (`SAMEPERIODLASTYEAR` on a marked date table) and variable-based measures
- Dynamic reporting with `SWITCH` and `SELECTEDVALUE`
- Variance analysis and drill-down storytelling (waterfall, treemap, scatter, combo charts)

**Data engineering / modeling**
- Dimensional modeling: star schema with a fact table, dimensions, a date table and a disconnected helper table
- Data cleaning in Python and Power Query: rebuilding a broken business key, integrity checks, type enforcement, column standardization
- Measure governance: one central `_Measures` table organized into Base / YTD / PYTD / SWITCH display folders
- Source-to-report flow: Excel source, Python repair step, CSV files, Power Query, in-memory model, interactive report

---

## Resume Bullets

- Built an interactive Power BI report over 2,440 transactions, 948 accounts and 1,000 products across 50 countries, comparing YTD vs. PYTD Sales, Gross Profit and Quantity for 2022-2024.
- Designed a star-schema data model (fact table, account and product dimensions, date table) and wrote DAX time-intelligence measures (`SAMEPERIODLASTYEAR`) that drive KPI cards, a waterfall, treemap, combo chart and scatter plot.
- Implemented a single-slicer metric selector (`SWITCH` + `SELECTEDVALUE` on a disconnected table) so one report page serves three metrics, with dynamic titles.
- Showed that the 2023 full-year gross-profit decline (-$265K) came with higher volume (+17.1K units), pointing to margin and product-mix pressure rather than weaker demand, and traced the largest drop to Indoor plants (-$237K).
- Found and repaired a broken customer key that had linked 60% of sales to a customer in the wrong country.

---

## Getting Started

1. Clone the repository:
   ```bash
   git clone https://github.com/AbenezerYBekele/Data-Analyst.git
   ```
2. Open `Power BI/Plant Co Sales.pbip` in a current version of Power BI Desktop (Windows).
3. Click **Home > Refresh**. The project ships without cached data, so the visuals are empty until then. If asked how to connect, choose **Anonymous** (the CSV files are read from this public repo).
4. Use the year and metric slicers, then drill into the waterfall and treemap.

---

## Roadmap

- Add a dedicated Sales performance page
- Add a map visual using account coordinates
- Add forecasting for profit and quantity
- Publish to Power BI Service with scheduled refresh
- Fill in the 312 "Unknown" accounts from the original workbook, then add country findings:
  ```bash
  python "Power BI/data/build_data.py" "path/to/Plant_DTS.xls"
  ```

---

## Author

Abenezer Y Bekele
