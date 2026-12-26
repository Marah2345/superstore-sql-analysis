# Superstore Sales Analysis (SQL + Power BI)

Analysis of a retail sales dataset (8,399 orders, 2009-2012) using SQL to answer business questions and Power BI to present the results in an interactive dashboard.

![Dashboard](dashboard.png)

## Questions answered with SQL
1. Overall orders, customers, sales and profit
2. Sales and profit by product category
3. Top 10 products by sales
4. Sales and profit by region
5. Sales and profit by year
6. Monthly sales trend
7. Top 10 customers by profit
8. Loss-making products
9. Effect of discounts on profit
10. Average order value by customer segment
11. Shipping cost and profit by ship mode
12. Best-selling product in each category

## Key findings
- **Furniture** has high sales ($5.18M) but a very low profit margin (2.3%), compared to 14.8% for Technology.
- **Technology** is the most profitable category ($886K).
- The **West** region has the highest sales, but **Ontario** has the highest profit.
- Sales dropped from 2009 to 2011 and recovered in 2012, but 2012 profit was lower than 2011.
- **Higher discounts reduce profit**: average profit per order is $249 with no discount and $135 with a 6%+ discount.
- Several **printers** (e.g. dot matrix models) generate the largest losses.
- **Delivery Truck** shipping is the most expensive (avg. $45 per order vs. about $8 for air).

## Dashboard (Power BI)
- KPI cards: total sales, orders and profit
- Charts: sales and profit by category, sales by year, profit by region, sales by sub-category
- Table of the top loss-making products
- Slicers for customer segment and year

## Data preparation
- Source: public Superstore sales dataset (training data, not real company data), from the `curran/data` repository on GitHub.
- Renamed columns to lowercase with underscores.
- Converted dates to ISO format (YYYY-MM-DD) so SQL date functions work.
- Imported into SQLite (table `superstore_sales`) and into Power BI.

## SQL concepts used
`GROUP BY`, `HAVING`, `ORDER BY`, `LIMIT`, `CASE WHEN`, `COUNT(DISTINCT)`, date functions (`strftime`), subqueries and window functions (`ROW_NUMBER() OVER (PARTITION BY ...)`).

## Tools
SQLite, DB Browser for SQLite, Power BI

## Files
- `queries.sql`: all queries
- `superstore.db`: SQLite database
- `superstore_sales.csv`: dataset
- `Superstore_Sales_Dashboard.pbix`: Power BI report
- `dashboard.png`: dashboard screenshot
