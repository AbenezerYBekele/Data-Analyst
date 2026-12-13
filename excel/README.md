# Excel Projects

Three workbooks that show the Excel skill set analysts are hired for: large-dataset handling, PivotTable reporting, interactive dashboards and core data tools (AutoFilter, Subtotals, sorting).

| Workbook | Records | Key features |
|---|---|---|
| [`Coffee Shop Sales.xlsx`](Coffee%20Shop%20Sales.xlsx) | 149,116 transactions | 5 PivotTables, 6 charts, slicer, KPI dashboard |
| [`BikeSales.xlsx`](BikeSales.xlsx) | 1,000 customers | 4 PivotTables, 7 charts, slicers, dashboard |
| [`vehicle management.xlsx`](vehicle%20management.xlsx) | 71 vehicles | AutoFilter, Subtotals, sorting, 2 PivotTables, chart |

---

## 1. Coffee Shop Sales Dashboard

**Dataset:** 149,116 point-of-sale transactions from 3 New York stores (Astoria, Hell's Kitchen, Lower Manhattan), January to June 2023: 9 product categories, 80 products. Fields include date, time, quantity, store, product category / type / detail and unit price; `Revenue = transaction_qty * unit_price` is calculated per row.

**What was built**
- A `Dashboard` sheet driven by **5 PivotTables**, **6 charts** and a **slicer**.
- KPIs for total revenue and transaction volume.
- Trends by month, day of week and hour of day to show customer behavior.

**Insights (recomputed from the workbook data)**
- **Total revenue: about $698.8K** from 214,470 items sold.
- **Revenue roughly doubled** from $81.7K in January to $166.5K in June.
- **Coffee ($270.0K) and Tea ($196.4K)** generate about 67% of revenue; Bakery is third ($82.3K).
- The three stores are within about 3% of each other (Hell's Kitchen $236.5K, Astoria $232.2K, Lower Manhattan $230.1K).
- **The morning rush drives sales:** 8:00 to 10:59 are the top three revenue hours, with 10:00 the single highest.

**Skills:** PivotTables and PivotCharts, slicers, calculated columns, working with a 149K-row sheet, dashboard layout, KPI design.

---

## 2. Bike Sales Dashboard

**Dataset:** 1,000 customers with marital status, gender, income, children, education, occupation, home ownership, cars, commute distance, region, age, age bracket and whether they **purchased a bike**.

**What was built**
- A `Dashboard` sheet with 3 charts on top of a pivot sheet with 4 PivotTables and 4 more charts, plus slicers for filtering.
- Average income by purchase outcome and other buyer-profile cuts.

**Insights (recomputed from the workbook data)**
- **481 of 1,000 customers (48.1%) bought a bike.**
- Buyers earned more on average: about **$58.0K vs $54.9K**.
- **Region matters:** Pacific has the highest purchase rate (58.9%), North America the lowest (43.3%).
- **Commute distance matters:** customers with 2-5 mile commutes buy most often (58.6%); those with 10+ mile commutes buy least (29.7%).

**Skills:** PivotTables, slicers, segmentation, conversion-rate analysis, dashboard design.

---

## 3. Vehicle Management

**Scenario:** A fleet of 71 institutional vehicles across 7 departments, analyzed to answer operational questions with Excel's built-in tools.

**Fields:** `ID #` · `YEAR` · `MAKE` · `TYPE` · `ODOMETER` · `DEPARTMENT ASSIGNED` · `PURCHASE PRICE` · `MAINTENANCE COST-ANNUAL`

| Sheet | Feature | Purpose / result |
|---|---|---|
| Q3.1 | AutoFilter | Count of Ford vehicles: **31** |
| Q3.2 | AutoFilter | Average purchase price for Telecomm: **$15,577** |
| Q4.1 | Subtotals | Average annual maintenance cost by vehicle type (sedans highest at about $1,217) |
| Q4.1 (2) | Subtotals | Vehicle count by department |
| Q5 | Sort | Fleet sorted by annual maintenance cost (descending) |
| Q6 | Sort | Fleet sorted by odometer (descending) |
| Chart1 | Chart | Visual summary |
| Sheet1 | PivotTable | Total odometer by department x make |
| Sheet2 | PivotTable | Average odometer by year, make and department |

**Skills:** AutoFilter, Subtotals, multi-level sorting, PivotTables, charts.

---

## Tools Index

PivotTables · PivotCharts · slicers · dashboards · calculated fields · AutoFilter · Subtotals · sorting · charts · large-sheet performance (100K+ rows)
