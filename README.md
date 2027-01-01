# 🛒 E-Commerce Sales & Customer Cohort Retention Analysis

An end-to-end data analytics portfolio project focused on e-commerce sales performance, customer cohort retention, and RFM customer segmentation using Python, SQL, Excel, and Power BI.

## 📌 Project Overview

This project analyzes e-commerce retail transaction data to uncover sales trends, customer purchasing behavior, customer retention patterns, and differences in customer value.

Python is used for data cleaning and processing, SQL for analytical queries, Excel for dataset inspection, and Power BI for interactive business dashboards.

The project demonstrates how raw transaction data can be transformed into structured datasets and visual insights to support data-driven business decisions.

## 🎯 Project Objectives

- Analyze monthly sales and revenue trends.
- Compare revenue across countries.
- Understand customer purchasing behavior.
- Analyze customer cohorts and retention patterns.
- Segment customers using RFM analysis.
- Create Power BI dashboards for business reporting.
- Export processed analysis results for further use.

## 🛠️ Tools & Technologies

| Technology | Application |
|---|---|
| Python | Data cleaning and processing |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| SQL | Revenue, customer, cohort, retention, and RFM queries |
| SQLite | Local database operations |
| Microsoft Excel | Dataset inspection |
| Power BI | Interactive dashboards |
| GitHub | Project hosting and documentation |

## 📊 Key Analysis Areas

### 1. E-Commerce Sales Analysis

Analyzes retail transaction data to understand business performance.

- Monthly revenue trends
- Country-wise revenue analysis
- Sales performance patterns
- Customer purchasing activity

### 2. Customer Cohort Analysis

Groups customers according to their first purchase period to study purchasing activity over time.

- Customer acquisition cohorts
- Monthly customer activity
- Cohort comparisons

### 3. Customer Retention Analysis

Examines how customer activity changes after the initial purchase period.

- Monthly cohort retention
- Customer retention patterns
- Comparisons between acquisition cohorts

### 4. RFM Customer Segmentation

RFM analysis evaluates customers using three metrics:

- **Recency:** How recently a customer made a purchase.
- **Frequency:** How often a customer made purchases.
- **Monetary:** How much a customer spent.

These metrics help distinguish customer segments, such as champions, loyal customers, and customers who may need re-engagement, according to the project's segmentation logic.

## 📸 Power BI Dashboard Previews

### 1. E-Commerce Sales & Customer Analytics

![E-Commerce Sales and Customer Analytics Dashboard](<powerbi/E-Commerce Sales & Customer Analytics.png.png>)

### 2. Customer Value & RFM Segmentation Analysis

![Customer Value and RFM Segmentation Dashboard](<powerbi/CUSTOMER VALUE & RFM SEGMENTATION ANALYSIS.png.png>)

The dashboards provide visual summaries of sales performance and customer segmentation. Open the Power BI report to explore the available report pages and visualizations.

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
├── powerbi/
│   ├── .gitkeep
│   ├── CUSTOMER VALUE & RFM SEGMENTATION ANALYSIS.png.png
│   └── E-Commerce Sales & Customer Analytics.png.png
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
├── requirements.txt
└── README.md
```

## 🚀 Getting Started

### Prerequisites

- Python 3
- Python packages listed in `requirements.txt`
- Microsoft Power BI Desktop to open the `.pbix` report
- A compatible SQLite environment if required by the scripts

### 1. Clone the Repository

```bash
git clone https://github.com/yaswanth-2124/Ecommerce-Cohort-Analysis.git
cd Ecommerce-Cohort-Analysis
```

Alternatively, download the repository as a ZIP file from GitHub.

### 2. Install Dependencies

```bash
python -m pip install -r requirements.txt
```

### 3. Review the Dataset

Open `Ecommerce-Cohort-Analysis.xlsx` to inspect the available transaction data and column names.

### 4. Run the Python Scripts

The Python scripts are available in the `src/` directory:

- `data_cleaning.py` — data cleaning and preparation.
- `load_to_sqlite.py` — loading data into a SQLite database.
- `export_sql_results.py` — exporting SQL analysis results.

Run each script from the project root after checking its input paths, database configuration, and dependencies. Follow the execution order required by the scripts.

### 5. Explore the SQL Queries

The `sql/` directory contains queries for revenue analysis, customer analysis, cohort analysis, retention analysis, and RFM segmentation.

Review the queries and execute them in the compatible database environment configured for the project.

### 6. Open the Power BI Report

Open `Ecommerce_Cohort_Analysis.pbix` using Microsoft Power BI Desktop.

If prompted, update the data source paths to match your local environment.

## 💡 Business Value

This project demonstrates how e-commerce transaction data can help businesses:

- Monitor revenue performance.
- Understand purchasing patterns.
- Evaluate customer retention over time.
- Compare customer value using RFM metrics.
- Identify opportunities to improve customer engagement.
- Present business insights through dashboards.

## 👨‍💻 Author

**Yaswanth Sai Vangala**

GitHub Profile: [@yaswanth-2124](https://github.com/yaswanth-2124)

Project Repository: [Ecommerce-Cohort-Analysis](https://github.com/yaswanth-2124/Ecommerce-Cohort-Analysis)

---
*Developed as a data analytics portfolio project.*

⭐ Explore the repository to review the code, SQL queries, processed datasets, and Power BI dashboard previews.
