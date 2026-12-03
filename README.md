# Sales Performance Analytics

## Project Overview

This project analyzes sales performance, profitability, customer segments, products, markets, and discount patterns using the Global Superstore dataset. The goal is to identify business trends, evaluate profitability, and provide actionable insights to support data-driven decision-making.

## Business Problem

Sales performance alone does not necessarily reflect business profitability. This project investigates sales trends, profitability across different markets and product categories, customer segments, and the relationship between discounts and profit margins.

## Objectives

- Analyze sales and profitability trends.
- Identify the best and worst performing markets and regions.
- Evaluate product and sub-category profitability.
- Analyze discount patterns and their relationship with profit.
- Identify business opportunities and areas for improvement.
- Develop interactive dashboards to support decision-making.

## Tools & Technologies

- **Python:** Data cleaning, data validation, exploratory data analysis and automation.
- **SQL (SQLite):** Data exploration, business queries, aggregations and advanced analysis.
- **Excel:** Pivot tables, charts, KPI analysis and data exploration.
- **Power BI:** Interactive dashboards, KPIs, data modeling and visualization.
- **Git & GitHub:** Version control and project documentation.

## Dataset

The project uses the Global Superstore dataset, containing sales transactions, products, customers, shipping information, geographical data and profitability metrics.

- **Rows:** 51,290
- **Original columns:** 24
- **Processed columns:** 30
- **Orders:** 25,035
- **Customers:** 1,590
- **Period:** 2011–2014

## Data Preparation & Quality

Data preparation and validation were performed using Python.

- Checked missing values and duplicate records.
- Evaluated data types and date consistency.
- Validated order and shipping dates.
- Checked sales, quantity, shipping costs and discounts.
- Reviewed profit and profit margin calculations.
- Created additional analytical columns.
- Prepared the cleaned dataset for SQL, Excel and Power BI.

### Data Quality Results

- 51,290 records analyzed.
- No duplicate records identified.
- Missing postal codes evaluated and handled during processing.
- Invalid date records: 0.
- Negative sales records: 0.
- Invalid discount values: 0.
- Negative shipping cost records: 0.
- Zero sales records: 0.
- Invalid quantity records: 0.

## Analytical Workflow

### 1. Python

- Data loading and inspection.
- Data cleaning and preprocessing.
- Data quality checks and validation.
- Exploratory data analysis.
- Business analysis.
- Data export and preparation for downstream tools.

### 2. SQL

- Sales and profit aggregations.
- Sales trends over time.
- Market and regional analysis.
- Product and sub-category performance.
- Customer segment analysis.
- Discount and profitability analysis.
- Advanced business queries.

### 3. Excel

- Pivot tables and PivotCharts.
- Sales and profit summaries.
- Market, region, category and customer analysis.
- KPI calculations.
- Interactive data exploration.

### 4. Power BI

- Data modeling and calendar table.
- DAX measures and KPIs.
- Year-over-year analysis.
- Interactive slicers.
- Cross-filtering between visuals.
- Desktop and mobile report layouts.
- Dashboard navigation.

## Key Performance Indicators

- Total Sales: $12,642,501.91
- Total Profit: $1,467,457.29
- Profit Margin: 11.61%
- Total Orders: 25,035
- Total Customers: 1,590
- Total Quantity: 178,312

## Key Business Insights

- APAC was the strongest market in terms of sales and profitability.
- EMEA presented a relatively low profit margin of 5.45%.
- Southeast Asia had a profit margin of approximately 2.02%.
- Technology was the strongest category in terms of sales and profit.
- The Tables sub-category generated significant losses.
- Copiers were among the highest-profit sub-categories.
- Paper presented a high profit margin.
- Discounts above 30% were associated with negative profit margins, suggesting a need for discount strategy evaluation.
- Canon imageCLASS 2200 was the most profitable product identified in the analysis.
- Cubify CubeX was among the products with the largest losses.

## Dashboards

### Sales Performance Overview

Provides an overview of sales, profit, profit margin, orders, average order value, sales trends, markets, customer segments and categories.

![Sales Performance Overview](images/sales_performance_overview.png)

### Profitability Drivers

Explores profitability by sub-category, discount patterns, customer segments, market and region performance, and top-performing products.

![Profitability Drivers](images/profitability_drivers.png)

## Project Structure

```text
sales-performance-analytics/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── notebooks/
│   └── 01_sales_analysis.ipynb
│
├── scripts/
│   ├── create_database.py
│   └── update_sales.py
│
├── sql/
│   ├── 01_exploration.sql
│   ├── 02_business_analysis.sql
│   ├── 03_advanced_analysis.sql
│   └── sales_analysis.db
│
├── excel/
│
├── powerbi/
│
├── images/
│   ├── sales_performance_overview.png
│   └── profitability_drivers.png
│
├── requirements.txt
├── .gitignore
└── README.md
```

## Conclusion

This project demonstrates an end-to-end data analytics workflow, combining Python, SQL, Excel and Power BI to transform raw sales data into business insights.

The analysis highlights the importance of evaluating profitability alongside sales growth, understanding regional and product performance, and assessing discount strategies to support better business decisions.
