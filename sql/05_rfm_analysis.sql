
-- ==========================================
-- ECOMMERCE COHORT ANALYSIS
-- 05. RFM CUSTOMER SEGMENTATION
-- ==========================================

-- 1. Calculate RFM metrics

WITH customer_rfm AS (
    SELECT
        CustomerID,

        CAST(
            julianday(
                (SELECT date(MAX(InvoiceDate), '+1 day')
                 FROM online_retail_cleaned)
            ) - julianday(MAX(InvoiceDate))
            AS INTEGER
        ) AS recency,

        COUNT(DISTINCT InvoiceNo) AS frequency,

        ROUND(
            SUM(Quantity * UnitPrice), 2
        ) AS monetary

    FROM online_retail_cleaned

    WHERE CustomerID IS NOT NULL
      AND Quantity > 0
      AND UnitPrice > 0

    GROUP BY CustomerID
),

-- 2. Calculate RFM scores

rfm_scores AS (
    SELECT
        CustomerID,
        recency,
        frequency,
        monetary,

        6 - NTILE(5) OVER (
            ORDER BY recency ASC
        ) AS R_score,

        NTILE(5) OVER (
            ORDER BY frequency ASC
        ) AS F_score,

        NTILE(5) OVER (
            ORDER BY monetary ASC
        ) AS M_score

    FROM customer_rfm
)

-- 3. Customer segmentation

SELECT
    CustomerID,
    recency,
    frequency,
    monetary,

    R_score,
    F_score,
    M_score,

    R_score || F_score || M_score AS RFM_score,

    CASE
        WHEN R_score >= 4
         AND F_score >= 4
         AND M_score >= 4
            THEN 'Champions'

        WHEN R_score >= 3
         AND F_score >= 3
            THEN 'Loyal Customers'

        WHEN R_score >= 4
         AND F_score <= 2
            THEN 'Recent Customers'

        WHEN R_score <= 2
         AND F_score >= 3
            THEN 'At Risk'

        WHEN R_score <= 2
         AND F_score <= 2
            THEN 'Lost Customers'

        ELSE 'Potential Customers'
    END AS customer_segment

FROM rfm_scores

ORDER BY RFM_score DESC;
