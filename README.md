# 🛒 E-Commerce Sales & Customer Cohort Analysis

**Analyzing retail sales, customer purchasing behavior, retention patterns, and customer value using Python, SQL, Excel, and Power BI.**

## 📌 Project Overview

This project focuses on analyzing e-commerce transaction data to understand business performance and customer behavior.

It combines Python-based data processing, SQL queries, Excel data, and Power BI dashboards to explore sales trends, customer activity, cohort retention, and RFM customer segmentation.

The objective is to transform transactional data into meaningful insights that can help businesses make informed, data-driven decisions.

## 🎯 Project Objectives

- Analyze overall sales and revenue performance.
- Identify monthly revenue trends and country-level revenue patterns.
- Understand customer purchasing behavior.
- Analyze customer cohorts and monthly retention.
- Perform RFM (Recency, Frequency, Monetary) customer analysis.
- Build interactive Power BI dashboards for business reporting.
- Organize the analysis workflow using Python and SQL.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and processing |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| SQL | Revenue, customer, cohort, and RFM analysis |
| Microsoft Excel | Transaction data storage and inspection |
| Power BI | Interactive dashboards and reporting |
| GitHub | Project documentation and version control |

## 📊 Project Analysis

### 1. E-Commerce Sales Analysis

Analyzes sales transactions to understand business performance.

Key analysis areas:
- Monthly revenue trends
- Country-wise revenue analysis
- Revenue performance
- Customer purchasing activity

### 2. Customer Cohort Analysis

Groups customers according to their initial purchase period to study customer activity over time.

Key analysis areas:
- Customer acquisition cohorts
- Customer activity by cohort
- Monthly cohort comparisons

### 3. Customer Retention Analysis

Examines how customer activity changes after the initial purchase period.

Key analysis areas:
- Monthly customer retention
- Cohort retention comparisons
- Customer engagement patterns

### 4. RFM Customer Analysis

RFM analysis evaluates customers using three metrics:

- **Recency:** How recently a customer made a purchase.
- **Frequency:** How often a customer made purchases.
- **Monetary:** How much a customer spent.

These metrics help identify differences in customer value and purchasing behavior.

## 📁 Project Structure

```text
Ecommerce-Cohort-Analysis/
│
├── data/
│   └── processed/
│       ├── cohort_retention.csv
│       ├── country_revenue.csv
│       └── monthly_revenue.csv
│
├── sql/
│   ├── 01_revenue_analysis.sql
│   ├── 02_customer_analysis.sql
│   ├── 03_cohort_analysis.sql
│   ├── 04_cohort_retention.sql
│   └── 05_rfm_analysis.sql
│
├── src/
│   ├── data_cleaning.py
│   ├── export_sql_results.py
│   └── load_to_sqlite.py
│
├── Ecommerce-Cohort-Analysis.xlsx
├── Ecommerce_Cohort_Analysis.pbix
└── README.md
```

## 🚀 Getting Started

### Prerequisites

Install the following tools:

- Python 3
- Microsoft Power BI Desktop
- A SQL-compatible environment such as SQLite
- Git (optional, for cloning and version control)

### Step 1: Download the Project

Clone the repository:

```bash
git clone https://github.com/yaswanth-2124/Ecommerce-Cohort-Analysis.git
cd Ecommerce-Cohort-Analysis
```

Alternatively, download the repository as a ZIP file from GitHub.

### Step 2: Install Python Libraries

Install the required libraries:

```bash
pip install pandas numpy matplotlib openpyxl
```

### Step 3: Review the Dataset

Open `Ecommerce-Cohort-Analysis.xlsx` in Microsoft Excel to inspect the available transaction data.

### Step 4: Run the Python Scripts

Run the scripts from the project root directory, using the appropriate order and configuration:

```bash
python src/data_cleaning.py
python src/load_to_sqlite.py
python src/export_sql_results.py
```

Ensure the required dataset and input/output paths are configured correctly before execution.

### Step 5: Explore the SQL Queries

Open the `.sql` files in the `sql/` directory to review the revenue, customer, cohort, retention, and RFM analysis queries.

### Step 6: Open the Power BI Dashboard

Open `Ecommerce_Cohort_Analysis.pbix` using Microsoft Power BI Desktop.

If prompted, configure the data source paths to match your local project folder.

## 📈 Business Value

This project demonstrates how retail transaction data can be used to:

- Monitor sales performance and revenue trends.
- Understand customer purchasing patterns.
- Evaluate customer retention over time.
- Compare customer value using RFM metrics.
- Support business reporting and data-driven decisions.

## 👨‍💻 Author

**Yaswanth Sai Vangala**

GitHub: [yaswanth-2124](https://github.com/yaswanth-2124)

Project: [E-Commerce Sales & Customer Cohort Analysis](https://github.com/yaswanth-2124/Ecommerce-Cohort-Analysis)
---

*This project is intended for educational purposes and data analytics portfolio development.*
