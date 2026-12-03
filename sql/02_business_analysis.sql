-- Sales Performance Analytics
-- File: 02_business_analysis.sql
-- Purpose: Business performance analysis


-- 1. Monthly sales and profit
SELECT
    order_year_month,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales
GROUP BY order_year_month
ORDER BY order_year_month;


-- 2. Category profitability
SELECT
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / SUM(sales) * 100,
        2
    ) AS profit_margin_pct
FROM sales
GROUP BY category
ORDER BY total_profit DESC;


-- 3. Sub-category profitability
SELECT
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / SUM(sales) * 100,
        2
    ) AS profit_margin_pct
FROM sales
GROUP BY sub_category
ORDER BY total_profit DESC;


-- 4. Top 10 products by sales
SELECT
    product_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity
FROM sales
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;


-- 5. Bottom 10 products by profit
SELECT
    product_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY product_name
ORDER BY total_profit ASC
LIMIT 10;


-- 6. Discount impact
SELECT
    discount,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales
GROUP BY discount
ORDER BY discount;


-- 7. Loss-making transactions
SELECT
    COUNT(*) AS loss_transactions,
    ROUND(SUM(sales), 2) AS sales_from_loss_transactions,
    ROUND(SUM(profit), 2) AS total_loss
FROM sales
WHERE profit < 0;


-- 8. Market profitability
SELECT
    market,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / SUM(sales) * 100,
        2
    ) AS profit_margin_pct
FROM sales
GROUP BY market
ORDER BY total_profit DESC;


-- 9. Shipping performance
SELECT
    ship_mode,
    ROUND(AVG(shipping_days), 2) AS average_shipping_days,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY ship_mode
ORDER BY average_shipping_days;

--* Sales and Profit by Market

SELECT
    market,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / SUM(sales) * 100,
        2
    ) AS profit_margin_pct
FROM sales
GROUP BY market
ORDER BY total_sales DESC;

-- Sales and Profit by Category

SELECT
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / SUM(sales) * 100,
        2
    ) AS profit_margin_pct
FROM sales
GROUP BY category
ORDER BY total_sales DESC;

-- Sales and Profit by Customer Segment

SELECT
    segment,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(
        SUM(profit) / SUM(sales) * 100,
        2
    ) AS profit_margin_pct
FROM sales
GROUP BY segment
ORDER BY total_sales DESC;

-- Sales and Profit by Region

SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / SUM(sales) * 100,
        2
    ) AS profit_margin_pct
FROM sales
GROUP BY region
ORDER BY total_sales DESC;

-- Profit by Sub-category

SELECT
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / SUM(sales) * 100,
        2
    ) AS profit_margin_pct
FROM sales
GROUP BY sub_category
ORDER BY total_profit DESC;

-- Profitability by Discount Level

SELECT
    CASE
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount <= 0.10 THEN 'Low Discount'
        WHEN discount <= 0.30 THEN 'Medium Discount'
        ELSE 'High Discount'
    END AS discount_level,
    COUNT(*) AS total_records,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / SUM(sales) * 100,
        2
    ) AS profit_margin_pct
FROM sales
GROUP BY discount_level
ORDER BY
    CASE discount_level
        WHEN 'No Discount' THEN 1
        WHEN 'Low Discount' THEN 2
        WHEN 'Medium Discount' THEN 3
        WHEN 'High Discount' THEN 4
    END;

    -- Top 10 Products by Profit

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
ORDER BY total_profit DESC
LIMIT 10;

-- Bottom 10 Products by Profit

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
ORDER BY total_profit ASC
LIMIT 10;

