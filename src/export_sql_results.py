import sqlite3
import pandas as pd
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent

DB_FILE = BASE_DIR / "ecommerce.db"
OUTPUT_DIR = BASE_DIR / "data" / "processed"

OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

conn = sqlite3.connect(DB_FILE)

queries = {

    "monthly_revenue.csv": """
        SELECT
            strftime('%Y-%m', InvoiceDate) AS sales_month,
            ROUND(SUM(Quantity * UnitPrice), 2) AS monthly_revenue
        FROM online_retail_cleaned
        GROUP BY sales_month
        ORDER BY sales_month;
    """,

    "country_revenue.csv": """
        SELECT
            Country,
            ROUND(SUM(Quantity * UnitPrice), 2) AS total_revenue
        FROM online_retail_cleaned
        GROUP BY Country
        ORDER BY total_revenue DESC;
    """,

    "top_products.csv": """
        SELECT
            Description,
            ROUND(SUM(Quantity * UnitPrice), 2) AS total_revenue
        FROM online_retail_cleaned
        GROUP BY Description
        ORDER BY total_revenue DESC
        LIMIT 10;
    """,

    "cohort_retention.csv": """
        WITH first_purchase AS (
            SELECT
                CustomerID,
                MIN(strftime('%Y-%m', InvoiceDate)) AS cohort_month
            FROM online_retail_cleaned
            WHERE CustomerID IS NOT NULL
            GROUP BY CustomerID
        ),

        activity AS (
            SELECT DISTINCT
                CustomerID,
                strftime('%Y-%m', InvoiceDate) AS activity_month
            FROM online_retail_cleaned
            WHERE CustomerID IS NOT NULL
        ),

        cohort_data AS (
            SELECT
                f.CustomerID,
                f.cohort_month,

                (
                    (CAST(substr(a.activity_month, 1, 4) AS INTEGER)
                    - CAST(substr(f.cohort_month, 1, 4) AS INTEGER)) * 12
                    +
                    CAST(substr(a.activity_month, 6, 2) AS INTEGER)
                    - CAST(substr(f.cohort_month, 6, 2) AS INTEGER)
                ) AS cohort_index

            FROM first_purchase f
            JOIN activity a
                ON f.CustomerID = a.CustomerID
        ),

        cohort_sizes AS (
            SELECT
                cohort_month,
                COUNT(DISTINCT CustomerID) AS total_customers
            FROM first_purchase
            GROUP BY cohort_month
        ),

        cohort_counts AS (
            SELECT
                cohort_month,
                cohort_index,
                COUNT(DISTINCT CustomerID) AS active_customers
            FROM cohort_data
            WHERE cohort_index >= 0
            GROUP BY cohort_month, cohort_index
        )

        SELECT
            c.cohort_month || '-01' AS cohort_month,
            c.cohort_index,
            s.total_customers,
            c.active_customers,
            ROUND(
                100.0 * c.active_customers
                / NULLIF(s.total_customers, 0),
                2
            ) AS retention_percentage

        FROM cohort_counts c
        JOIN cohort_sizes s
            ON c.cohort_month = s.cohort_month

        ORDER BY
            c.cohort_month,
            c.cohort_index;
    """,

    "rfm_customers.csv": """
        WITH customer_rfm AS (
            SELECT
                CustomerID,
                MAX(InvoiceDate) AS last_purchase_date,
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

        rfm_scores AS (
            SELECT
                CustomerID,
                CAST(
                    julianday(
                        (SELECT MAX(InvoiceDate)
                         FROM online_retail_cleaned)
                    )
                    - julianday(last_purchase_date)
                    AS INTEGER
                ) AS recency,
                frequency,
                monetary
            FROM customer_rfm
        )

        SELECT
            CustomerID,
            recency,
            frequency,
            monetary,
            NTILE(5) OVER (
                ORDER BY recency DESC
            ) AS recency_score,
            NTILE(5) OVER (
                ORDER BY frequency ASC
            ) AS frequency_score,
            NTILE(5) OVER (
                ORDER BY monetary ASC
            ) AS monetary_score
        FROM rfm_scores;
    """
}

try:
    for filename, query in queries.items():

        df = pd.read_sql_query(query, conn)

        output_path = OUTPUT_DIR / filename

        df.to_csv(output_path, index=False)

        print(
            f"Exported: {filename} "
            f"({len(df)} rows)"
        )

    print("\nAll SQL analysis files exported successfully!")

finally:
    conn.close()