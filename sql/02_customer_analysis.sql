
-- ==========================================
-- ECOMMERCE COHORT ANALYSIS
-- 02. CUSTOMER ANALYSIS
-- ==========================================

-- 1. Total unique customers
SELECT
    COUNT(DISTINCT CustomerID) AS total_customers
FROM online_retail_cleaned;


-- 2. Top 10 customers by revenue
SELECT
    CustomerID,
    ROUND(SUM(Quantity * UnitPrice), 2) AS total_revenue
FROM online_retail_cleaned
GROUP BY CustomerID
ORDER BY total_revenue DESC
LIMIT 10;


-- 3. Number of orders per customer
SELECT
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS total_orders
FROM online_retail_cleaned
GROUP BY CustomerID
ORDER BY total_orders DESC
LIMIT 20;


-- 4. Customer purchase frequency
SELECT
    CustomerID,
    COUNT(*) AS total_purchases
FROM online_retail_cleaned
GROUP BY CustomerID
ORDER BY total_purchases DESC
LIMIT 20;


-- 5. Repeat vs one-time customers
SELECT
    CASE
        WHEN order_count = 1 THEN 'One-time Customer'
        ELSE 'Repeat Customer'
    END AS customer_type,
    COUNT(*) AS customer_count
FROM (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS order_count
    FROM online_retail_cleaned
    GROUP BY CustomerID
) AS customer_orders
GROUP BY customer_type;


-- 6. Customer revenue contribution
SELECT
    CustomerID,
    ROUND(SUM(Quantity * UnitPrice), 2) AS customer_revenue,
    ROUND(
        SUM(Quantity * UnitPrice) * 100.0 /
        (SELECT SUM(Quantity * UnitPrice)
         FROM online_retail_cleaned),
        2
    ) AS revenue_percentage
FROM online_retail_cleaned
GROUP BY CustomerID
ORDER BY customer_revenue DESC
LIMIT 20;


-- 7. Average spending per customer
SELECT
    ROUND(
        SUM(Quantity * UnitPrice) /
        COUNT(DISTINCT CustomerID),
        2
    ) AS average_customer_spending
FROM online_retail_cleaned;
