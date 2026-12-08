# Swiggy Restaurant Analytics Dashboard | Power BI

An interactive analytics project exploring Swiggy restaurant and menu data using Power BI and MySQL.

## Project overview

The project analyzes approximately **197,430 records** from a Swiggy restaurant/menu dataset. SQL is used for querying and analysis, and Power BI is used for interactive reporting.

## Dashboard pages

1. **Overview** — KPI cards, restaurant distribution, state-level map and monthly listing trend.
2. **Restaurants Analysis** — state, city and restaurant analysis with interactive filters.
3. **Price Analysis** — food price distribution, category comparisons and price-versus-rating analysis.

## Tools

- Power BI, Power Query and DAX
- MySQL
- Microsoft Excel

## Analysis

- Restaurant distribution across states and cities
- Top cities by restaurant count
- Monthly, daily and weekly trends
- Veg and Non-Veg menu analysis
- Average food price by category
- Price distribution and expensive dishes
- State-wise price comparison
- Price versus rating analysis

## Repository contents

- `SQL/swiggy_analysis_queries.sql` — MySQL table setup and analysis queries
- `Dashboard/` — add the Power BI `.pbix` report here
- `Screenshots/` — add dashboard page screenshots here

## How to use

1. Download the Power BI report from the `Dashboard` folder once it is added.
2. Open it using Power BI Desktop.
3. If prompted, connect the report to the appropriate source data.
4. Use slicers and report navigation to explore the analysis.
5. To reproduce SQL analysis, update the CSV path in the SQL script for your computer and run it in MySQL Workbench.

## Dataset note

The source CSV is not included. The dataset used during development contained approximately 197,430 records. Do not redistribute the original dataset unless you have permission.

## Note on restaurant counts

Counts based on `Restaurant Name` are distinct-name counts. If the same restaurant name appears in multiple cities or locations, use a stable business ID or a combined location key for exact business-level counts.
