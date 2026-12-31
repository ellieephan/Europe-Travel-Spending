# European Travel Spending

**Which expenses account for the most spending in each city?**

[Open the interactive dashboard](https://ellieephan.github.io/Europe-Travel-Spending/) · [Download Excel](Dashboard.xlsx?raw=true) · [View summary data](summary.csv)

[![The cost of a city break — €415,695 sample spending](overview.svg)](https://ellieephan.github.io/Retail-Margin-Lab/studio.html#Travel)

**[Explore all seven dashboards](https://ellieephan.github.io/Retail-Margin-Lab/studio.html#Travel)** · Expand any comparison below to stay on GitHub.

<details>
<summary><b>All</b> · €415,695 sample spending</summary>

Category | Spend EUR | Purchases | Average
--- | ---: | ---: | ---:
Shopping | 146062.39 | 3996 | €36.55
Attractions | 109102.79 | 4004 | €27.25
Food | 81131.7 | 3960 | €20.49
Other | 46380.28 | 4040 | €11.48
Transport | 33018.24 | 4000 | €8.25

Compare purchase size alongside frequency. Totals reflect sample purchases across the selected cities.

</details>

<details>
<summary><b>Amsterdam</b> · €53,319 sample spending</summary>

Category | Spend EUR | Purchases | Average
--- | ---: | ---: | ---:
Shopping | 19740.07 | 503 | €39.24
Attractions | 14099.39 | 509 | €27.70
Food | 9738.28 | 469 | €20.76
Other | 5600.53 | 502 | €11.16
Transport | 4140.62 | 498 | €8.31

Compare purchase size alongside frequency. Totals reflect sample purchases across the selected cities.

</details>

<details>
<summary><b>Barcelona</b> · €49,465 sample spending</summary>

Category | Spend EUR | Purchases | Average
--- | ---: | ---: | ---:
Shopping | 16535.36 | 474 | €34.88
Attractions | 13156.67 | 498 | €26.42
Food | 9959.45 | 491 | €20.28
Other | 5711.47 | 487 | €11.73
Transport | 4101.59 | 496 | €8.27

Compare purchase size alongside frequency. Totals reflect sample purchases across the selected cities.

</details>

<details>
<summary><b>Berlin</b> · €53,071 sample spending</summary>

Category | Spend EUR | Purchases | Average
--- | ---: | ---: | ---:
Shopping | 18091.94 | 496 | €36.48
Attractions | 13921.7 | 513 | €27.14
Food | 11491.82 | 541 | €21.24
Other | 5653.32 | 492 | €11.49
Transport | 3912.13 | 479 | €8.17

Compare purchase size alongside frequency. Totals reflect sample purchases across the selected cities.

</details>

<details>
<summary><b>Lisbon</b> · €52,649 sample spending</summary>

Category | Spend EUR | Purchases | Average
--- | ---: | ---: | ---:
Shopping | 19220.77 | 532 | €36.13
Attractions | 12972.13 | 484 | €26.80
Food | 9969.18 | 505 | €19.74
Other | 5990.25 | 517 | €11.59
Transport | 4496.2 | 520 | €8.65

Compare purchase size alongside frequency. Totals reflect sample purchases across the selected cities.

</details>

<details>
<summary><b>Paris</b> · €49,325 sample spending</summary>

Category | Spend EUR | Purchases | Average
--- | ---: | ---: | ---:
Shopping | 17098.41 | 482 | €35.47
Attractions | 12837.84 | 468 | €27.43
Food | 9536.88 | 477 | €19.99
Other | 5985.23 | 540 | €11.08
Transport | 3867.04 | 489 | €7.91

Compare purchase size alongside frequency. Totals reflect sample purchases across the selected cities.

</details>

<details>
<summary><b>Prague</b> · €51,588 sample spending</summary>

Category | Spend EUR | Purchases | Average
--- | ---: | ---: | ---:
Shopping | 18500.79 | 484 | €38.22
Attractions | 13511.87 | 493 | €27.41
Food | 9662.54 | 478 | €20.21
Other | 5852.53 | 497 | €11.78
Transport | 4060.76 | 496 | €8.19

Compare purchase size alongside frequency. Totals reflect sample purchases across the selected cities.

</details>

<details>
<summary><b>Rome</b> · €53,731 sample spending</summary>

Category | Spend EUR | Purchases | Average
--- | ---: | ---: | ---:
Shopping | 18797.36 | 519 | €36.22
Attractions | 14821.3 | 543 | €27.30
Food | 10142.15 | 489 | €20.74
Other | 5775.2 | 513 | €11.26
Transport | 4195.37 | 512 | €8.19

Compare purchase size alongside frequency. Totals reflect sample purchases across the selected cities.

</details>

<details>
<summary><b>Vienna</b> · €52,547 sample spending</summary>

Category | Spend EUR | Purchases | Average
--- | ---: | ---: | ---:
Shopping | 18077.69 | 506 | €35.73
Attractions | 13781.89 | 496 | €27.79
Food | 10631.4 | 510 | €20.85
Other | 5811.75 | 492 | €11.81
Transport | 4244.53 | 510 | €8.32

Compare purchase size alongside frequency. Totals reflect sample purchases across the selected cities.

</details>

Shopping accounted for **€146,062.39** of €415,695.40 in sample spending (35.1%). Its 3,996 purchases were fewer than the 4,040 in Other, yet cost more than three times as much. Compare purchase size before setting a category budget.


## Explore the data

The original group planner supplied 20,000 sample transactions. This edition compares spending by category. A trip day pools transactions from many dates. The totals do not represent the cost of one family holiday.

Use the web filters to compare selections and download the visible breakdown. In Excel 365, choose a **city** in **Dashboard B5**. SUMIFS calculates the totals and XLOOKUP displays the selection label. The chart tracks transactions by category. The workbook opens without macros.

## Optional Excel automation

The source files below are separate from the .xlsx workbook. They have been reviewed as text and have not been run in desktop Excel.

1. Open a copy of Dashboard.xlsx in Excel for Windows with Power Query. Save as an Excel Macro-Enabled Workbook (.xlsm).
2. Review [PortfolioReport.bas](PortfolioReport.bas). In the VBA editor, import the module into this copy. Run **BuildReport** once. It creates a local Power Query and a PivotTable on the Analysis sheet. No external data source is required.
3. Change values in the existing SourceData rows without resizing the table. Run **RefreshReport** to update the query and pivot. They cover all rows. Dashboard B5 filters only the dashboard.
4. Run **ExportDashboard** to choose a PDF destination for the current view.

For a macro-free query, paste [Summary.pq](Summary.pq) into a blank query’s Advanced Editor and load it to a new sheet. Records = Transactions, Measure = Spend EUR, Eligible = At least EUR 50. Ratios use summed counts.

## Project credit

Bailey Beiting, Ellie Phan and Lily Korecky developed the original Group 3 planner. I worked on the dashboard, charts, data preparation and formulas. This portfolio version adds a web dashboard and optional automation to the original analysis.

Group 3 • Bailey Beiting, Ellie Phan and Lily Korecky
