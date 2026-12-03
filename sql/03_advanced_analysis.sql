-- Sales Performance Analytics
-- File: 03_advanced_analysis.sql
-- Purpose: Advanced SQL analysis using CTEs and window functions


-- 1. Rank categories by sales
WITH category_sales AS (
    SELECT
        category,
        SUM(sales) AS total_sales
    FROM sales
    GROUP BY category
)

SELECT
    category,
    ROUND(total_sales, 2) AS total_sales,
    RANK() OVER (
        ORDER BY total_sales DESC
    ) AS sales_rank
FROM category_sales;


-- 2. Rank markets by profit
WITH market_profit AS (
    SELECT
        market,
        SUM(profit) AS total_profit
    FROM sales
    GROUP BY market
)

SELECT
    market,
    ROUND(total_profit, 2) AS total_profit,
    RANK() OVER (
        ORDER BY total_profit DESC
    ) AS profit_rank
FROM market_profit;


-- 3. Monthly sales growth
WITH monthly_sales AS (
    SELECT
        order_year_month,
        SUM(sales) AS total_sales
    FROM sales
    GROUP BY order_year_month
),

sales_with_previous_month AS (
    SELECT
        order_year_month,
        total_sales,
        LAG(total_sales) OVER (
            ORDER BY order_year_month
        ) AS previous_month_sales
    FROM monthly_sales
)

SELECT
    order_year_month,
    ROUND(total_sales, 2) AS total_sales,
    ROUND(previous_month_sales, 2) AS previous_month_sales,
    ROUND(
        (
            total_sales - previous_month_sales
        ) / previous_month_sales * 100,
        2
    ) AS growth_pct
FROM sales_with_previous_month;


-- 4. Product ranking inside each category
WITH product_sales AS (
    SELECT
        category,
        product_name,
        SUM(sales) AS total_sales
    FROM sales
    GROUP BY
        category,
        product_name
)

SELECT
    category,
    product_name,
    ROUND(total_sales, 2) AS total_sales,
    RANK() OVER (
        PARTITION BY category
        ORDER BY total_sales DESC
    ) AS category_rank
FROM product_sales;


-- 5. Top 5 products in each category
WITH product_sales AS (
    SELECT
        category,
        product_name,
        SUM(sales) AS total_sales
    FROM sales
    GROUP BY
        category,
        product_name
),

ranked_products AS (
    SELECT
        category,
        product_name,
        total_sales,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY total_sales DESC
        ) AS product_rank
    FROM product_sales
)

SELECT
    category,
    product_name,
    ROUND(total_sales, 2) AS total_sales,
    product_rank
FROM ranked_products
WHERE product_rank <= 5;


-- 6. Running total of monthly sales
WITH monthly_sales AS (
    SELECT
        order_year_month,
        SUM(sales) AS total_sales
    FROM sales
    GROUP BY order_year_month
)

SELECT
    order_year_month,
    ROUND(total_sales, 2) AS monthly_sales,
    ROUND(
        SUM(total_sales) OVER (
            ORDER BY order_year_month
        ),
        2
    ) AS cumulative_sales
FROM monthly_sales;


-- 7. Classify transactions by profitability
SELECT
    order_id,
    product_name,
    sales,
    profit,
    CASE
        WHEN profit < 0 THEN 'Loss'
        WHEN profit = 0 THEN 'Break-even'
        ELSE 'Profitable'
    END AS profitability_status
FROM sales
LIMIT 100;

-- Market Profit Ranking

SELECT
    market,
    ROUND(SUM(profit), 2) AS total_profit,
    RANK() OVER (
        ORDER BY SUM(profit) DESC
    ) AS profit_rank
FROM sales
GROUP BY market
ORDER BY profit_rank;

-- Monthly Sales Growth

WITH monthly_sales AS (
    SELECT
        order_year_month,
        SUM(sales) AS total_sales
    FROM sales
    GROUP BY order_year_month
)

SELECT
    order_year_month,
    ROUND(total_sales, 2) AS total_sales,
    ROUND(
        LAG(total_sales) OVER (
            ORDER BY order_year_month
        ),
        2
    ) AS previous_month_sales,
    ROUND(
        (
            total_sales - LAG(total_sales) OVER (
                ORDER BY order_year_month
            )
            ) / NULLIF(
                LAG(total_sales) OVER (
                    ORDER BY order_year_month
                ),
                0
            ) * 100,
        2
    ) AS monthly_growth_pct
FROM monthly_sales
ORDER BY order_year_month;

-- Year-over-Year Sales Growth

WITH monthly_sales AS (
    SELECT
        order_year_month,
        SUM(sales) AS total_sales
    FROM sales
    GROUP BY order_year_month
),

sales_comparison AS (
    SELECT
        order_year_month,
        total_sales,
        LAG(total_sales, 12) OVER (
            ORDER BY order_year_month
        ) AS previous_year_sales
    FROM monthly_sales
)

SELECT
    order_year_month,
    ROUND(total_sales, 2) AS total_sales,
    ROUND(previous_year_sales, 2) AS previous_year_sales,
    ROUND(
        (total_sales - previous_year_sales)
        / NULLIF(previous_year_sales, 0) * 100,
        2
    ) AS yoy_growth_pct
FROM sales_comparison
ORDER BY order_year_month;
