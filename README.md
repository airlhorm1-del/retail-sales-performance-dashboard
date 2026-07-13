# Retail Sales Performance Analysis

A data analytics portfolio project: cleaning a messy raw retail sales dataset, building a Power BI dashboard, and independently validating the results using a normalized SQL database — covering data cleaning, data modeling, DAX, and SQL.

## Business Problem

Which regions, product categories, and payment methods drive the most revenue, and where might discounts be eating into profit? This project simulates an analyst being handed raw order-level data and turning it into decision-ready insight.

## Dataset

The dataset is a **synthetically generated** fictional online retail store's 2024 order data (~1,530 rows, 14 columns: OrderID, OrderDate, CustomerName, Region, Country, Category, Product, Quantity, UnitPrice, Discount, ShippingCost, PaymentMethod, CustomerAge, Email), built with intentional real-world messiness — inconsistent date formats, inconsistent text casing, prices stored as text, missing values, duplicate rows, and blank rows — to allow for genuine data cleaning practice.

## Process

### 1. Data Cleaning (Power Query)
- Standardized inconsistent date formats into a single date type
- Fixed inconsistent text casing/spelling (e.g. `north`/`NORTH`/`Nort` → `North`)
- Removed `$` symbols and converted UnitPrice to a proper decimal type
- Handled missing values and empty strings across Region, Age, Email, ShippingCost, and Date
- Removed duplicate and fully blank rows

### 2. Data Modeling (Power BI / DAX)
- Built a star schema with dedicated dimension tables (`Date_dim`, `Customer_dim`, `Product_dim`, `location_dim`) related to the main `raw_retail_sales_data` fact table via one-to-many relationships
- Built a `Sales` calculated column (`UnitPrice * Quantity`) for row-level detail
- Built a `Total Sales` measure (`SUM` over the calculated column) for correct aggregation across filter context (category, region, month)
- Identified and corrected the monthly sales trend line, which was initially sorting by value instead of chronologically: built a `Month Number` column in `Date_dim` and applied Power BI's "Sort by Column" feature (Month Name sorted by Month Number), then re-pointed the chart's axis to pull `Month Name` directly from `Date_dim` to ensure the relationship and sort were both correctly applied

### 3. Dashboard (3 pages)

**Page 1 — Executive Overview**
![Executive Overview](screenshots/page1_executive_overview.png)
- KPIs: Total Sales (211.27K), Total Quantity Sold (3K), Total Shipping Cost (9.26K)
- Sales by category (bar chart)
- Shipping cost by country (bar chart)
- Sales trend by month (line chart, chronologically sorted)
- Filters: Date range, Country, Category

**Page 2 — Product Performance**
![Product Performance](screenshots/page2_product_performance.png)
- Sales by individual product (horizontal bar)
- Category performance broken down by region (clustered column)
- Filters: Product, Category

**Page 3 — Customer / Market Analysis**
![Customer Market Analysis](screenshots/page3_customer_market_analysis.png)
- Customer locations (map)
- Top customers by sales (bar chart)
- Sales by region (bar chart)
- Sales by age group (bar chart)
- Filters: Region, Country, Age group

### 4. Data Modeling & SQL Analysis

To demonstrate relational database and SQL skills alongside the Power BI/Power Query work, the cleaned dataset was also split into three normalized tables and loaded into a SQLite database (`sql/retail_sales.db`), independent of the Power BI file — showing the same underlying data modeled and queried a second way.

**Schema**

| Table | Key | Description |
|---|---|---|
| `customers` | `CustomerID` (PK) | Customer name, email, age, region, country |
| `products` | `ProductID` (PK) | Product name, category, unit price |
| `orders` | `OrderID` (PK), `CustomerID` (FK), `ProductID` (FK) | Order date, quantity, discount, shipping cost, payment method |

`orders` is the fact table (one row per transaction), joined to the `customers` and `products` dimension tables via foreign keys — a standard star-schema pattern.

**SQL Queries (`sql/queries.sql`)**

All queries use JOINs and aggregations to independently reproduce the same insights shown in the Power BI dashboard:
1. Revenue by category
2. Revenue by region
3. Top 10 best-selling products by revenue
4. Spend by customer age bracket
5. Average shipping cost vs. revenue by country
6. Monthly revenue trend
7. Top 10 customers by lifetime spend

**Tools used:** SQLite (via DB Browser for SQLite). Tables can be reproduced in any SQL environment (SQLite, PostgreSQL, MySQL) by importing the CSVs in `/sql` and running `queries.sql`.

## Dashboard Walkthrough

A short screen recording walking through the dashboard is included: [`retail-sales-dashboard-walkthrough.mp4`](retail-sales-dashboard-walkthrough.mp4)

## Key Insights
- Revenue is concentrated in a handful of top categories and regions rather than spread evenly
- Certain countries carry disproportionately high shipping costs relative to their revenue contribution
- Customer spend varies meaningfully by age bracket, suggesting targeted marketing could improve ROI
- A small group of top customers accounts for a large share of lifetime revenue

## Recommendations
- Prioritize marketing spend toward the highest-revenue categories and regions
- Investigate shipping cost structures in countries where cost is high relative to revenue
- Consider loyalty or retention programs targeted at top-spending customers
- Review discount strategy where high discount rates don't correspond to higher order volume

## Limitations
- Dataset is synthetically generated, not real transactional data — patterns are illustrative, not reflective of an actual business
- No return/refund data included, so net revenue may differ from gross figures shown

## Project Structure
```
project/
├── README.md
├── retail_sales_dashboard.pbix
├── data/
│   └── raw_retail_sales_data.csv
├── screenshots/
│   ├── page1_executive_overview.png
│   ├── page2_product_performance.png
│   └── page3_customer_market_analysis.png
└── sql/
    ├── customers.csv
    ├── products.csv
    ├── orders.csv
    ├── retail_sales.db
    └── queries.sql
```

## Tools Used
Power BI · Power Query (M) · DAX · SQL (SQLite) · Excel
