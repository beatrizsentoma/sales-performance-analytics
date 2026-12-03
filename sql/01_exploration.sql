-- Sales Performance Analytics
-- File: 01_exploration.sql
-- Purpose: Initial exploration and validation of the sales dataset


-- 1. Preview the dataset
SELECT *
FROM sales
LIMIT 10;


-- 2. Count total rows
SELECT
    COUNT(*) AS total_rows
FROM sales;


-- 3. Check date range
SELECT
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date
FROM sales;


-- 4. Count unique orders
SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM sales;


-- 5. Count unique customers
SELECT
    COUNT(DISTINCT customer_id) AS total_customers
FROM sales;


-- 6. Main business KPIs
SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers
FROM sales;


-- 7. Average order value
SELECT
    ROUND(
        SUM(sales) / COUNT(DISTINCT order_id),
        2
    ) AS average_order_value
FROM sales;


-- 8. Overall profit margin
SELECT
    ROUND(
        SUM(profit) / SUM(sales) * 100,
        2
    ) AS profit_margin_pct
FROM sales;


-- 9. Sales by category
SELECT
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity
FROM sales
GROUP BY category
ORDER BY total_sales DESC;


-- 10. Sales by market
SELECT
    market,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales
GROUP BY market
ORDER BY total_sales DESC;


-- 11. Sales by customer segment
SELECT
    segment,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales
GROUP BY segment
ORDER BY total_sales DESC;


--* Check total records
SELECT
    COUNT(*) AS total_rows
FROM sales;

-- Check total sales and profit
SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales;