
-- ECOMMERCE COHORT ANALYSIS
-- 01: REVENUE ANALYSIS

-- 1. Total transactions
SELECT COUNT(*) AS total_transactions
FROM online_retail_cleaned;

-- 2. Total revenue
SELECT ROUND(SUM(Quantity * UnitPrice), 2) AS total_revenue
FROM online_retail_cleaned;

-- 3. Unique customers
SELECT COUNT(DISTINCT CustomerID) AS total_customers
FROM online_retail_cleaned;

-- 4. Monthly revenue
SELECT
    strftime('%Y-%m', InvoiceDate) AS sales_month,
    ROUND(SUM(Quantity * UnitPrice), 2) AS monthly_revenue
FROM online_retail_cleaned
GROUP BY sales_month
ORDER BY sales_month;

-- 5. Top 10 products
SELECT
    Description,
    ROUND(SUM(Quantity * UnitPrice), 2) AS total_revenue
FROM online_retail_cleaned
GROUP BY Description
ORDER BY total_revenue DESC
LIMIT 10;

-- 6. Revenue by country
SELECT
    Country,
    ROUND(SUM(Quantity * UnitPrice), 2) AS total_revenue
FROM online_retail_cleaned
GROUP BY Country
ORDER BY total_revenue DESC;

-- 7. Average order value
SELECT
    ROUND(
        SUM(Quantity * UnitPrice) /
        COUNT(DISTINCT InvoiceNo), 2
    ) AS average_order_value
FROM online_retail_cleaned;
