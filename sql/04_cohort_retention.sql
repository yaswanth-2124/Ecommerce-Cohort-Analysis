
-- ==========================================
-- ECOMMERCE COHORT ANALYSIS
-- 04. COHORT RETENTION PERCENTAGE
-- ==========================================

-- 1. Find each customer's first purchase month

WITH customer_first_purchase AS (
    SELECT
        CustomerID,
        MIN(strftime('%Y-%m', InvoiceDate)) AS cohort_month
    FROM online_retail_cleaned
    WHERE CustomerID IS NOT NULL
    GROUP BY CustomerID
),

-- 2. Find customer activity months

customer_activity AS (
    SELECT DISTINCT
        CustomerID,
        strftime('%Y-%m', InvoiceDate) AS activity_month
    FROM online_retail_cleaned
    WHERE CustomerID IS NOT NULL
),

-- 3. Calculate cohort index

cohort_data AS (
    SELECT
        a.CustomerID,
        f.cohort_month,
        a.activity_month,

        (
            CAST(strftime('%Y', a.activity_month || '-01') AS INTEGER)
            - CAST(strftime('%Y', f.cohort_month || '-01') AS INTEGER)
        ) * 12
        +
        (
            CAST(strftime('%m', a.activity_month || '-01') AS INTEGER)
            - CAST(strftime('%m', f.cohort_month || '-01') AS INTEGER)
        ) AS cohort_index

    FROM customer_activity a
    JOIN customer_first_purchase f
        ON a.CustomerID = f.CustomerID
),

-- 4. Calculate original cohort size

cohort_size AS (
    SELECT
        cohort_month,
        COUNT(DISTINCT CustomerID) AS total_customers
    FROM customer_first_purchase
    GROUP BY cohort_month
),

-- 5. Calculate active customers

cohort_counts AS (
    SELECT
        cohort_month,
        cohort_index,
        COUNT(DISTINCT CustomerID) AS active_customers
    FROM cohort_data
    GROUP BY cohort_month, cohort_index
)

-- 6. Calculate retention percentage

SELECT
    c.cohort_month,
    c.cohort_index,
    s.total_customers,
    c.active_customers,

    ROUND(
        c.active_customers * 100.0 /
        s.total_customers,
        2
    ) AS retention_percentage

FROM cohort_counts c

JOIN cohort_size s
    ON c.cohort_month = s.cohort_month

ORDER BY
    c.cohort_month,
    c.cohort_index;
