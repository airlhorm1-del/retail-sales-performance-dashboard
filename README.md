# Retail Sales Performance Analysis — Power BI Dashboard

This project analyzes a retail sales dataset to identify which products, regions, and customer segments drive revenue — and where the business may be over- or under-allocating resources (e.g. shipping cost vs. sales output). The dataset was sourced from Kaggle, cleaned and modeled in Power Query, and visualized in Power BI using a star-schema data model.

**Dataset:** synthetic retail sales data from Kaggle (1,530 rows, 14 columns), made deliberately messy for cleaning practice. The raw file is in this repo: `data/raw_retail_sales_data.csv`
**Tools used:** Power Query (data cleaning), Power BI (data modeling, DAX, visualization)

This project uses a synthetic/simulated retail sales dataset sourced from Kaggle, containing intentionally "messy" data (inconsistent formatting, missing values, duplicates) designed to mirror the kind of real-world data quality issues analysts encounter. The raw file is included in this repo under `/data/raw_retail_sales_data.csv` for transparency — you can see exactly what the data looked like before cleaning, and compare it against the cleaning steps documented below.

---

### 🧠 Learnings

- Cleaning and standardizing messy real-world data in Power Query (inconsistent text, mixed date formats, duplicates, nulls)
- Building a star-schema data model with fact and dimension tables
- Writing DAX measures for core business metrics
- Deriving business insights and recommendations through exploratory analysis
- Building a multi-page dashboard for stakeholder presentation

---

### ✅ Page 1: Executive Overview

> High-level KPIs and overall sales performance across categories, countries, and time.

![Executive Overview](screenshots/page1_executive_overview.png)

- KPIs: Total Sales (211.27K), Total Quantity Sold (3K), Total Shipping Cost (9.26K)
- Sales by category (bar chart)
- Shipping cost by country (bar chart)
- Sales trend by month (line chart) — corrected to sort chronologically (Jan → Dec) via Sort by Column on Month Number
- Filters: Date range, Country, Category

---

### ✅ Page 2: Product Performance

> Breakdown of sales by individual product and by category across regions.

![Product Performance](screenshots/page2_product_performance.png)

- Sales by individual product (horizontal bar)
- Category performance broken down by region (clustered column)
- Filters: Product, Category

---

### ✅ Page 3: Customer / Market Analysis

> Customer distribution, top spenders, and sales by region and age group.

![Customer Market Analysis](screenshots/page3_customer_market_analysis.png)

- Customer locations (map)
- Top customers by sales (bar chart)
- Sales by region (bar chart)
- Sales by age group (bar chart)
- Filters: Region, Country, Age group

---

## 🎯 Business Question
Which products, regions, and customer segments are driving revenue, and where is the business over- or under-indexed in resource allocation?

This was framed as if a business stakeholder needed a clear view of sales performance across products, geography, and customer demographics to guide inventory, marketing, and shipping decisions.

---

## 🧹 Data Cleaning Process (Power Query)

The raw dataset (1,530 rows, 14 columns) had significant real-world data quality issues, including:

- **Inconsistent category text** — e.g. `Bookss`, `Home&Kitchen`, `Home and Kitchen`, `ELECTRONICS`, `electronics` all referring to the same categories (29 raw variants collapsed down to ~7 clean categories)
- **Inconsistent region text** — casing, typos, and trailing spaces (e.g. `NORTH`, `north`, `North `, `Nort`, `Sout`, `Wets`, `Centeral`) — 22 raw variants collapsed to 5 clean regions
- **Inconsistent payment method formatting** — abbreviations and mixed casing (e.g. `CC`, `Pay Pal`, `PAYPAL`, `Credit_Card`, `COD`, `cash on delivery`)
- **Inconsistent date formats** — at least 4–5 different formats mixed within a single column (`2024/09/14`, `16-Jun-2024`, `2024-01-16`, `05-28-2024`, `29/10/2024`). **This was the most challenging part of the cleaning process** — resolving mixed date formats into a single consistent date type required parsing each format pattern individually rather than relying on a single automatic type conversion.
- **Currency symbols mixed into numeric fields** (e.g. `$33.25` alongside plain `137.72` in UnitPrice)
- **Missing values** scattered across nearly every column (Email, ShippingCost, UnitPrice, and CustomerAge had the most nulls)
- **29 exact duplicate rows**
- **Negative values** in fields that should only be positive (resolved with absolute value conversion)

**Steps applied in Power Query included:** removing duplicates, filtering invalid/error rows, standardizing text casing (capitalization, trimming, cleaning), replacing errors, converting absolute values, building a conditional column for age grouping, and restructuring the flat file into a star schema.

📄 **For a full breakdown of every issue, exact row counts, and how each was resolved, see [data_quality_report.md](data_quality_report.md).**

---

## 🗂️ Data Model
Built a star schema in Power BI with the following structure:

- **Fact table:** `raw_retail_sales_data` (transactions: OrderID, OrderDate, Quantity, UnitPrice, Discount, ShippingCost, Sales)
- **Dimension tables:**
  - `Customer_dim` (CustomerName, Age_group, CustomerAge)
  - `Product_dim` (Category, Product)
  - `location_dim` (Country, Region)
  - `Date_dim` (Date, Day, Day Name, Month Name, Month Number)

All dimension tables relate to the fact table via one-to-many relationships, enabling clean filtering and aggregation across all report pages.

---

## 🧮 Key DAX Measure

```dax
total_sales = SUM(raw_retail_sales_data[Sales])
```

This measure sums the pre-calculated `Sales` column (Quantity × UnitPrice, net of discount) from the fact table, and is used as the core metric across all three dashboard pages — from the top-level KPI card to every category, region, and customer breakdown.

---

## 💡 Key Insights

1. **Electronics is the dominant category**, outselling every other category — and it leads consistently across *all five regions*, not just in one geography, suggesting broad-based demand rather than a regional anomaly.
2. **Books is the weakest-performing category** across the board, both in total sales and individual product performance.
3. **Sales are fairly evenly distributed across regions** — South leads slightly, but North, Central, East, and West are all within a comparable range, indicating no single region is significantly underperforming.
4. **Customer spend skews toward the 45–54 age group**, followed by 55–64 and 35–44. The 18–24 and 65+ segments contribute the least.
5. **Top individual products** (Smartwatch, Power Bank, Laptop Stand) are all electronics, reinforcing the category-level trend.
6. **Shipping cost isn't necessarily aligned with sales volume** — the Netherlands has the highest shipping cost among countries shown, which is worth investigating for potential fulfillment inefficiencies.

---

## ✅ Recommendations

1. **Prioritize electronics inventory and marketing spend**, given consistent demand across every region.
2. **Investigate the Books category's underperformance** — check whether this is a genuine demand issue, a pricing issue, or a residual data/categorization issue (raw data included inconsistent labels like "Bookss" that could indicate mismapped SKUs).
3. **Target marketing toward the 35–54 age bracket**, where spending is already concentrated, while testing acquisition campaigns aimed at growing the 18–24 segment.
4. **Audit shipping cost efficiency** in countries like the Netherlands where shipping cost is high relative to sales output, to identify potential cost-saving opportunities.

---

## ⚠️ Limitations
- Dataset is historical/static (sourced from Kaggle) and does not reflect real-time or live business data — insights are illustrative of the analysis process rather than actionable for a real company.
- The monthly sales trend line was initially sorted alphabetically by month name rather than chronologically, which would have visually misrepresented the trend as declining. This was caught during QA and corrected using Power BI's "Sort by Column" feature (Month Name sorted by Month Number) before publishing this project.
- Customer demographic fields (age, region) are self-reported/synthetic in the source dataset and may not reflect real-world customer distributions.

---

## 🔗 Links
- **Raw data:** included in this repo (`data/raw_retail_sales_data.csv`), exactly as downloaded before cleaning
- **Power BI file (.pbix):** included in this repo (`retail_sales_dashboard.pbix`) — download and open in Power BI Desktop to explore interactively

---

## 🛠️ Skills Demonstrated
Data cleaning & transformation · Power Query (M) · Data modeling (star schema) · DAX · Data visualization · Business insight generation · Power BI
