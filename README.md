# 🍽️ Swiggy Restaurant Analytics Dashboard | Power BI

An interactive Power BI project analyzing Swiggy restaurant listings, menu items, prices, ratings and geographic distribution across India.

## Dashboard preview

### 1. Overview
![Swiggy dashboard overview](Screenshots/Overview.png)

### 2. Restaurants Analysis
![Swiggy restaurants analysis](Screenshots/Restaurants-Analysis.png)

### 3. Price Analysis
![Swiggy price analysis](Screenshots/Price-Analysis.png)

## Project at a glance

| Metric | Dashboard value |
|---|---:|
| Restaurant listings | 984 |
| States represented | 28 |
| Cities represented | 28 |
| Menu records | Approximately 197K |
| Average restaurant rating | 4.34 / 5 |
| Average food price | ₹268.51 |

*Values above are those displayed in the uploaded dashboard screenshots. Counts and averages reflect the report's current filters and calculation definitions.*

## Dashboard pages

### Overview
- KPI cards for restaurants, menu items, average rating and average food price
- Top 10 cities by restaurant count
- Veg and Non-Veg menu distribution
- Monthly restaurant listing trend
- Top restaurants by average rating

### Restaurants Analysis
- India map showing restaurant distribution
- Restaurant count by state
- Top 10 states and cities
- Top restaurant locations
- State distribution and monthly trend

### Price Analysis
- Average, highest, lowest and median food prices
- Food price distribution by price range
- Average price by food category
- Veg versus Non-Veg price comparison
- Top 10 expensive dishes
- State-wise average price
- Price versus rating analysis

## Tools and technologies

- **Power BI Desktop** — dashboard development and visualization
- **Power Query** — data cleaning and transformation
- **DAX** — measures and calculated columns
- **MySQL** — data querying and analysis
- **Microsoft Excel** — data preparation

## Dataset information

- Dataset: Swiggy restaurant and menu dataset
- Records: approximately 197,430
- Fields include restaurant names, locations, cities, states, categories, dish names, food types, prices, ratings and rating counts.

The source CSV is not included in this repository. Please ensure you have the right to access and use the dataset before redistributing it.

## Repository structure

```text
.
├── Dashboard/
│   └── swiggydashboard.pbix
├── Screenshots/
│   ├── Overview.png
│   ├── Restaurants-Analysis.png
│   └── Price-Analysis.png
├── SQL/
│   └── swiggy_analysis_queries.sql
└── README.md
```

## How to use

1. Download `Dashboard/swiggydashboard.pbix`.
2. Open it in Microsoft Power BI Desktop.
3. If Power BI requests the source data, connect it to your own authorized copy of the dataset and refresh.
4. Use the slicers and page navigation to explore the report.
5. To run the SQL script, create the database/table as described in the script, update the local CSV file path, and enable `LOCAL INFILE` if your MySQL setup requires it.

## Data preparation and analysis

- Applied Trim and Clean transformations to text fields.
- Checked price, rating and rating-count fields for invalid or negative values.
- Corrected date formatting and data types.
- Used SQL queries to explore restaurant counts, trends, food types, ratings and pricing.
- Built interactive KPI cards, charts, maps, filters and report navigation in Power BI.

## Key takeaways shown in the current report

- The overview displays 984 restaurant listings across 28 states and 28 cities.
- The report displays approximately 197K menu records.
- The displayed average rating is 4.34/5 and the displayed average food price is ₹268.51.
- The food-type visual shows approximately 178K Veg and 19K Non-Veg menu records.

These are dashboard observations, not claims of causal relationships. Use the report filters to explore how results change.

## Author

**Amit Gupta**  
Aspiring Data Analyst

**Skills:** Power BI | SQL | Python | Excel | Power Query | DAX | Data Cleaning | Data Visualization

---

⭐ If you find this project useful, feel free to explore the report and share feedback.
