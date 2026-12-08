# Swiggy Restaurant Analytics Dashboard | Power BI

An interactive data analytics project exploring Swiggy restaurant and menu data using Power BI and MySQL.

## Project overview

This project analyzes approximately **197,430 records** from a Swiggy restaurant and menu dataset. It uses SQL for querying and analysis and Power BI for interactive reporting.

## Dashboard pages

1. **Overview** — KPI cards, restaurant distribution, state-level map and monthly listing trend.
2. **Restaurants Analysis** — state, city and restaurant analysis with interactive filters.
3. **Price Analysis** — food price distribution, category comparisons and price-versus-rating analysis.

## Tools and technologies

- Microsoft Power BI
- Power Query
- DAX
- MySQL
- Microsoft Excel

## Analysis included

- Restaurant distribution across states and cities
- Top cities by restaurant count
- Monthly, daily and weekly trends
- Veg and Non-Veg menu analysis
- Average food price by category
- Price distribution and expensive dishes
- State-wise price comparison
- Price versus rating analysis

## Repository structure

```text
Dashboard/swiggydashboard.pbix
Screenshots/Overview.webp
Screenshots/Restaurants-Analysis.webp
Screenshots/Price-Analysis.webp
SQL/swiggy_analysis_queries.sql
README.md
```

## How to use

1. Download the Power BI report from the `Dashboard` folder.
2. Open it using Power BI Desktop.
3. If prompted, connect the report to the appropriate source data.
4. Use the slicers and report navigation to explore the analysis.
5. To reproduce the SQL analysis, open the script in MySQL Workbench, update the CSV path in the data-loading statement, and run it against your local dataset.

## Dataset note

The source CSV is not included in this repository. The dataset used during development contained approximately 197,430 records. Do not redistribute the original dataset unless you have permission.

## Notes

Restaurant counts based on `Restaurant Name` are distinct-name counts. If the same restaurant name appears in different cities or locations, a unique business key or a combined location key may be more appropriate for exact business-level counts.
