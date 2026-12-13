# Plant Co. Sales Performance Dashboard

**Power BI | DAX | Power Query | Data Modeling | Time Intelligence**

An interactive Power BI dashboard that analyzes Plant Co.'s Sales, Gross Profit, and Quantity from 2022 to 2024. It compares Year-to-Date (YTD) against Previous Year-to-Date (PYTD) performance and breaks results down by month, country, product, and customer account.

<img width="640" height="360" alt="image" src="https://github.com/user-attachments/assets/ac5b0d8e-0837-4feb-bc58-135e1134a687" />
<img width="640" height="360" alt="image" src="https://github.com/user-attachments/assets/ab8a9a5c-16c3-4150-8d85-0bf530256786" />


---

## Project Summary

| | |
|---|---|
| **Objective** | Give management a single view of YTD vs. PYTD performance and show where growth or decline originates |
| **Period** | January 2022 to April 2024 |
| **Data volume** | 2,440 transactions, 948 accounts (plus 1 record with a missing `Account_id`) across 50 countries, 1,000 products |
| **Source** | Excel workbook (`Accounts`, `Plant_FACT`, `Plant_Hierarchy` sheets); not included in the repo |
| **Deliverable** | One-page interactive report with a dynamic metric selector |

---

## Key Findings

| Period | Gross Profit | GP % | Change vs. prior period |
|---|---|---|---|
| 2022 (full year) | $5.42M | 40.09% | n/a (first year of data) |
| 2023 (full year) | $5.15M | 39.62% | -$265.3K |
| 2024 (Jan 1 to Apr 14) | $1.40M | 39.15% | -$77.6K (vs. Jan 1 to Apr 14, 2023) |

The 2022 and 2023 rows are full-year totals (the report's year-end YTD); 2024 is a partial year because the data ends on April 14, 2024. All figures were re-verified against the model's data.

- **China is the largest driver of the 2023 decline**, with a gross profit drop of about $405K, followed by Sweden and the United States.
- **Volume held up while profit fell.** 2023 quantity rose to 555.7K units (up 17.1K) while average realized revenue per unit fell from $25.08 to $23.39 (-6.7%), so the gross profit decline points to price and product-mix pressure rather than lower demand.
- **Full-year margin slipped** from 40.09% (2022) to 39.62% (2023).
- **2024 is trending below 2023** for the same Jan 1 to Apr 14 window: gross profit -$77.6K, quantity -12.4K units, and GP% 39.15% vs 39.80%.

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

Star-schema design with one fact table, two dimensions, a date table, and a disconnected selector table.

```
Dim_Accounts ──(Account_id)── Fact_Sales ──(Product_id)──> Dim_Product
                                  ^
                              Dim_Date

slc_Values (disconnected)  ->  drives the metric SWITCH
_Measures                  ->  central measure table
```

| Table | Role |
|---|---|
| `Fact_Sales` | Sales, quantity, price, COGS, date, account, and product keys |
| `Dim_Accounts` | Customer, country, coordinates, address (de-duplicated on `Account_id`) |
| `Dim_Product` | Family, Group, Name hierarchy, size, and type |
| `Dim_Date` | Calendar table with an `Inpast` flag for PYTD logic |
| `slc_Values` | Helper table for the metric selector |
| `_Measures` | Measures organized into Base, YTD, PYTD, and SWITCH folders |

---

## Selected DAX

```DAX
Gross Profit = [Sales] - [COGs]
GP%          = DIVIDE([Gross Profit], [Sales])

YTD_Sales  = TOTALYTD([Sales], Fact_Sales[Date_Time])

PYTD_Sales =
    CALCULATE(
        [Sales],
        SAMEPERIODLASTYEAR(Dim_Date[Date]),
        Dim_Date[Inpast] = TRUE
    )

S_YTD =
VAR selected_value = SELECTEDVALUE(Slc_Values[Values])
RETURN
    SWITCH(selected_value,
        "Sales",        [YTD_Sales],
        "Quantity",     [YTD_Quantity],
        "Gross Profit", [YTD_GrossProfit],
        BLANK()
    )

YTD VS PYTD = [S_YTD] - [S_PYTD]
```

---

## Data Preparation (Power Query)

- Imported three Excel sheets and promoted headers.
- Enforced data types for dates, numeric fields, and IDs.
- Prepared `Dim_Accounts` keyed on `Account_id` (one source record has a blank `Account_id`; see Roadmap).
- Standardized column names (for example, `latitude2` to `latitude`).
- Built the `slc_Values` helper table for the metric selector.

---

## Skills Demonstrated

**Analytics**
- DAX time intelligence (`TOTALYTD`, `SAMEPERIODLASTYEAR`) and variable-based measures
- Dynamic reporting with `SWITCH` and `SELECTEDVALUE`
- Variance analysis and drill-down storytelling (waterfall, treemap, scatter, combo charts)

**Data engineering / modeling**
- Dimensional modeling: star schema with a fact table, dimensions, a date table and a disconnected helper table
- Data cleaning and shaping in Power Query: type enforcement, de-duplication on a business key, column standardization
- Measure governance: one central `_Measures` table organized into Base / YTD / PYTD / SWITCH display folders
- Source-to-report flow: Excel source, Power Query transforms, in-memory model, interactive report

---

## Resume Bullets

- Built an interactive Power BI report over 2,440 transactions, 948 accounts and 1,000 products across 50 countries, comparing YTD vs. PYTD Sales, Gross Profit and Quantity for 2022-2024.
- Designed a star-schema data model (fact table, account and product dimensions, date table) and wrote DAX time-intelligence measures (`TOTALYTD`, `SAMEPERIODLASTYEAR`) that drive KPI cards, a waterfall, treemap, combo chart and scatter plot.
- Implemented a single-slicer metric selector (`SWITCH` + `SELECTEDVALUE` on a disconnected table) so one report page serves three metrics, with dynamic titles.
- Showed that the 2023 full-year gross-profit decline (-$265K) came with higher volume (+17.1K units), pointing to margin and product-mix pressure rather than weaker demand, and traced the largest country-level drop to China (about -$405K).

---

## Getting Started

1. Clone the repository:
   ```bash
   git clone https://github.com/AbenezerYBekele/Data-Analyst.git
   ```
2. Open [`Power BI/Bi projects.pbix`](Bi%20projects.pbix) in Power BI Desktop (Windows).
3. The source workbook (`Plant_DTS.xls`, with `Accounts`, `Plant_FACT` and `Plant_Hierarchy` sheets) is **not stored in this repo**. If data does not load, go to **Home > Transform data > Data source settings > Change Source**, point to your local copy and click **Refresh**.
4. Use the year and metric slicers, then drill into the waterfall and treemap.

---

## Roadmap

- Add a dedicated Sales performance page
- Add a map visual using account coordinates
- Add forecasting for profit and quantity
- Publish to Power BI Service with scheduled refresh
- Fix the blank `Account_id` record in `Dim_Accounts`, then convert the `Dim_Accounts` to `Fact_Sales` relationship (currently many-to-many, both directions) to one-to-many, single direction

---

## Author

Abenezer Y Bekele
