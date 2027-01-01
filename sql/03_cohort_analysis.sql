
-- ==========================================
-- ECOMMERCE COHORT ANALYSIS
-- 03. COHORT RETENTION ANALYSIS
-- ==========================================

-- 1. Identify each customer's first purchase month

WITH customer_first_purchase AS (
    SELECT
        CustomerID,
        MIN(strftime('%Y-%m', InvoiceDate)) AS cohort_month
    FROM online_retail_cleaned
    WHERE CustomerID IS NOT NULL
    GROUP BY CustomerID
),

-- 2. Identify customer activity month

customer_activity AS (
    SELECT DISTINCT
        CustomerID,
        strftime('%Y-%m', InvoiceDate) AS activity_month
    FROM online_retail_cleaned
    WHERE CustomerID IS NOT NULL
),

-- 3. Combine cohort and activity data

cohort_data AS (
    SELECT
        c.CustomerID,
        f.cohort_month,
        c.activity_month,

        (
            CAST(strftime('%Y', c.activity_month || '-01') AS INTEGER)
            - CAST(strftime('%Y', f.cohort_month || '-01') AS INTEGER)
        ) * 12
        +
        (
            CAST(strftime('%m', c.activity_month || '-01') AS INTEGER)
            - CAST(strftime('%m', f.cohort_month || '-01') AS INTEGER)
        ) AS cohort_index

    FROM customer_activity c
    JOIN customer_first_purchase f
        ON c.CustomerID = f.CustomerID
)

-- 4. Calculate monthly cohort retention

SELECT
    cohort_month,
    cohort_index,
    COUNT(DISTINCT CustomerID) AS active_customers

FROM cohort_data

GROUP BY
    cohort_month,
    cohort_index

ORDER BY
    cohort_month,
    cohort_index;