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
| **Data volume** | 2,440 transactions, 948 accounts across 50 countries, 1,000 products |
| **Source** | `Accounts`, `Plant_FACT` and `Plant_Hierarchy` tables, stored as CSV in [`data/`](data) |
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

Star-schema design with one fact table, two dimensions, a date table, and a disconnected selector table. Every relationship is one-to-many with single-direction filtering.

```
Dim_Accounts <──(Account_id)── Fact_Sales ──(Product_id)──> Dim_Product
                                   │
                              (Date_Time)
                                   v
                                Dim_Date

slc_Values (disconnected)  ->  drives the metric SWITCH
_Measures                  ->  central measure table
```

| Table | Role |
|---|---|
| `Fact_Sales` | Sales, quantity, price, COGS, date, account, and product keys |
| `Dim_Accounts` | Customer, country, coordinates, address (blank keys removed, de-duplicated on `Account_id`) |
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

- Loaded the three source tables through one reusable `LoadCsv` function driven by a `DataFolder` parameter (a web URL or a local folder), so the report refreshes on any machine.
- Enforced data types for dates, numeric fields, and IDs, using a fixed `en-US` culture so refresh works with any regional settings.
- Removed the one source record with a blank `Account_id`, then de-duplicated `Dim_Accounts` on `Account_id` so it is a clean one-side key.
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
2. Open [`Power BI/Bi projects.pbip`](Bi%20projects.pbip) in Power BI Desktop (Windows), then click **Refresh**.
   - By default the data loads from the CSV files in [`data/`](data) on GitHub, so no setup is needed.
   - To work offline, go to **Home > Transform data > Edit parameters** and set `DataFolder` to your local `Power BI\data` folder (for example `C:\Data-Analyst\Power BI\data`).
3. Use the year and metric slicers, then drill into the waterfall and treemap.

### Project files

| Path | What it is |
|---|---|
| `Bi projects.pbip` | Power BI Project: open this. The model and report are stored as text, so changes show up in Git diffs |
| `Bi projects.SemanticModel/` | Data model in TMDL: tables, Power Query, relationships, and DAX measures |
| `Bi projects.Report/` | Report layout and theme |
| `data/` | Source data as CSV (`Accounts`, `Plant_FACT`, `Plant_Hierarchy`) |
| `Bi projects.pbix` | Original single-file version, kept for reference. It still points to a local Excel path and has the old many-to-many account relationship, so use the `.pbip` instead |

---

## Roadmap

- Add a dedicated Sales performance page
- Add a map visual using account coordinates
- Add forecasting for profit and quantity
- Publish to Power BI Service with scheduled refresh

---

## Author

Abenezer Y Bekele
