# European travel spending

**Which expenses account for the most spending in each city?**

[Open the interactive dashboard](https://ellieephan.github.io/Europe-Travel-Spending/) · [Download Excel](Dashboard.xlsx?raw=true) · [View summary data](summary.csv)

Shopping accounted for **€146,062.39** of €415,695.40 in sample spending (35.1%). Its 3,996 purchases were fewer than the 4,040 in Other, yet cost more than three times as much. Compare purchase size before setting a category budget.

[![Dashboard preview](preview.png)](https://ellieephan.github.io/Europe-Travel-Spending/)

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
