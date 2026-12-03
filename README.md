# Global Superstore — Sales Performance Analytics

## Project Overview

An end-to-end data analytics project using the Global Superstore dataset to evaluate sales performance, profitability, customer segments, products, markets, and discount strategies.

The project combines Python, SQL, Excel, and Power BI to transform raw transactional data into actionable business insights and support data-driven decision-making.

## Business Problem

High sales revenue does not necessarily translate into high profitability.

This project investigates sales trends, market performance, product profitability, customer segments, and discount patterns to identify business opportunities and areas requiring improvement.

## Project Objectives

- Analyze sales and profitability trends over time.
- Identify high- and low-performing markets and regions.
- Evaluate product and sub-category profitability.
- Investigate the relationship between discounts and profit margins.
- Analyze customer segment performance.
- Develop interactive dashboards to support business decisions.

## Tools & Technologies

| Technology | Application |
|---|---|
| Python | Data cleaning, validation, exploratory analysis, and processing |
| Pandas | Data manipulation and transformation |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| SQL (SQLite) | Data exploration and business analysis |
| Excel | PivotTables, PivotCharts, and KPI analysis |
| Power BI | Data modeling, DAX measures, and interactive dashboards |
| Git & GitHub | Version control and project documentation |

## Dataset

The project uses the Global Superstore dataset, containing transactional sales, customer, product, shipping, and geographical information.

| Dataset Information | Value |
|---|---:|
| Total Records | 51,290 |
| Original Columns | 24 |
| Processed Columns | 30 |
| Total Orders | 25,035 |
| Total Customers | 1,590 |
| Analysis Period | 2011–2014 |

## Data Preparation & Quality

Python was used to inspect, clean, transform, and validate the dataset before analysis.

Key preparation activities:

- Checked missing values and duplicate records.
- Standardized data types and date fields.
- Validated order and shipping dates.
- Checked sales, quantities, shipping costs, and discount values.
- Reviewed profit and profit margin calculations.
- Created additional analytical columns.
- Prepared the processed dataset for SQL, Excel, and Power BI.

### Data Quality Results

- 51,290 records analyzed.
- 0 duplicate records in the processed dataset.
- Missing postal codes identified and handled during data preparation.
- 0 invalid date records.
- 0 negative sales records.
- 0 invalid discount values.
- 0 negative shipping cost records.
- 0 zero-sales records.
- 0 invalid quantity records.

The original dataset contained missing postal code values. These were evaluated during data preparation, and the processed dataset contains no missing values.

## Analytical Workflow

### 1. Python — Data Preparation and Analysis

- Data loading and inspection.
- Data cleaning and preprocessing.
- Data quality validation.
- Exploratory data analysis.
- Business metric calculations.
- Export of processed data.

### 2. SQL — Business Analysis

- Sales and profit aggregations.
- Sales trends over time.
- Market and regional performance.
- Product and sub-category analysis.
- Customer segment analysis.
- Discount and profitability analysis.
- Advanced business queries.

### 3. Excel — Business Reporting

- PivotTables and PivotCharts.
- Sales and profit summaries.
- Market, region, category, and customer analysis.
- KPI calculations.
- Interactive data exploration.

[View Excel Analysis](excel/sales_analysis.xlsx)

### 4. Power BI — Interactive Dashboards

- Data modeling and calendar table.
- DAX measures and KPIs.
- Year-over-year analysis.
- Interactive slicers and cross-filtering.
- Dashboard navigation.
- Desktop and mobile report layouts.

[View Power BI Report](powerbi/sales.pbix)

## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Sales | $12,642,501.91 |
| Total Profit | $1,467,457.29 |
| Profit Margin | 11.61% |
| Total Orders | 25,035 |
| Total Customers | 1,590 |
| Total Quantity Sold | 178,312 |

## Key Business Insights

### Market Performance

- APAC was the strongest market in terms of sales and total profit.
- EMEA presented a relatively low profit margin of 5.45%.
- Southeast Asia recorded a profit margin of approximately 2.02%, indicating an opportunity to investigate regional profitability.

### Product Performance

- Technology was the strongest product category in terms of sales and profit.
- The Tables sub-category generated significant losses.
- Copiers were among the highest-profit sub-categories.
- Paper presented a high profit margin.
- Canon imageCLASS 2200 was the most profitable product identified.
- Cubify CubeX was among the products with the largest losses.

### Discount Strategy

- High discount levels were associated with negative profitability.
- Discounts above 30% presented a significant profitability concern.
- Discount policies should be evaluated to balance revenue growth and profit margins.

## Power BI Dashboards

### 1. Sales Performance Overview

Provides an executive overview of sales, profit, profit margin, orders, average order value, monthly performance, markets, and product categories.

![Sales Performance Overview](images/sales_performance_overview.png)

### 2. Profitability Drivers

Explores profit by sub-category, discount impact, customer segment performance, market and regional profitability, and the top 10 products by profit.

![Profitability Drivers](images/profitability_drivers.png)

## Project Structure

```text
sales-performance-analytics/
│
├── data/
│   ├── raw/
│   │   └── Global_Superstore2.csv
│   └── processed/
│       └── sales_clean.csv
│
├── excel/
│   └── sales_analysis.xlsx
│
├── images/
│   ├── sales_performance_overview.png
│   └── profitability_drivers.png
│
├── notebooks/
│   └── 01_sales_analysis.ipynb
│
├── powerbi/
│   └── sales.pbix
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
├── .gitignore
├── README.md
└── requirements.txt
```

## Installation & Usage

### 1. Clone the Repository

```bash
git clone https://github.com/beatrizsentoma/sales-performance-analytics.git
cd sales-performance-analytics
```

### 2. Create a Virtual Environment

```bash
python -m venv .venv
```

### 3. Activate the Environment

Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

### 4. Install Dependencies

```bash
pip install -r requirements.txt
```

### 5. Explore the Project

- Open `notebooks/01_sales_analysis.ipynb` to explore the Python analysis.
- Open the SQL scripts in the `sql/` directory to review business queries.
- Open `excel/sales_analysis.xlsx` to explore the Excel analysis.
- Open `powerbi/sales.pbix` using Power BI Desktop to interact with the dashboards.

## Conclusion

This project demonstrates an end-to-end data analytics workflow, combining Python, SQL, Excel, and Power BI to transform raw sales data into meaningful business insights.

The analysis highlights why profitability should be evaluated alongside revenue, how product and regional performance can reveal business opportunities, and why discount strategies require careful monitoring.

The final deliverables include a cleaned dataset, SQL analysis, an Excel workbook, and interactive Power BI dashboards.

