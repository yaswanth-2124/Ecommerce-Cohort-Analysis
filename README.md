# 🛒 E-Commerce Sales & Customer Cohort Retention Analysis

**An end-to-end data analytics project exploring e-commerce sales performance, customer purchasing behavior, cohort retention, and customer segmentation using Python, SQL, Excel, and Power BI.**

## 📌 Project Overview

This project analyzes e-commerce retail transaction data to understand revenue trends, customer behavior, and customer retention patterns.

The project combines Python for data cleaning and processing, SQL for business analysis, Excel for data inspection, and Power BI for interactive data visualization.

The goal is to transform raw transaction data into meaningful insights that support data-driven business decisions.

## 🎯 Project Objectives

- Analyze sales and revenue performance.
- Identify monthly revenue trends and country-wise sales patterns.
- Understand customer purchasing behavior.
- Analyze customer cohorts and retention over time.
- Perform RFM (Recency, Frequency, Monetary) customer analysis.
- Build interactive Power BI dashboards.
- Generate reusable datasets for reporting and visualization.

## 🛠️ Tools & Technologies

| Technology | Purpose |
|---|---|
| Python | Data cleaning and processing |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| SQL | Sales, customer, cohort, retention, and RFM analysis |
| SQLite | Local database management, if configured in the project |
| Microsoft Excel | Dataset inspection and storage |
| Power BI | Interactive dashboards and reporting |
| GitHub | Project hosting and documentation |

## 📊 Project Analysis

### 1. E-Commerce Sales Analysis

Analyzes retail transactions to understand sales performance.

Analysis areas:
- Monthly revenue trends
- Country-wise revenue analysis
- Sales performance
- Customer purchasing activity

### 2. Customer Cohort Analysis

Groups customers according to their first purchase period to understand how their purchasing activity changes over time.

Analysis areas:
- Customer acquisition cohorts
- Monthly customer activity
- Comparisons across customer cohorts

### 3. Customer Retention Analysis

Examines whether customers return and make purchases in subsequent periods.

Analysis areas:
- Monthly customer retention
- Cohort retention patterns
- Customer engagement trends

### 4. RFM Customer Analysis

RFM analysis evaluates customers using three metrics:

- **Recency:** How recently a customer purchased.
- **Frequency:** How often a customer purchased.
- **Monetary:** How much a customer spent.

These metrics help assess customer value and purchasing behavior.

## 📸 Power BI Dashboard

The Power BI dashboard provides visual insights into sales performance and customer retention.

### Sales Analysis Dashboard

![Sales Dashboard](powerbi/sales_dashboard.png)

### Customer Cohort & Retention Dashboard

![Customer Retention Dashboard](powerbi/retention_dashboard.png)

> **Note:** Upload the dashboard screenshots to the `powerbi/` folder using the exact filenames shown above. If you have only one screenshot, remove the section for the screenshot you have not uploaded.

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
├── src/
│   ├── data_cleaning.py
│   ├── load_to_sqlite.py
│   └── export_sql_results.py
│
├── sql/
│   ├── 01_revenue_analysis.sql
│   ├── 02_customer_analysis.sql
│   ├── 03_cohort_analysis.sql
│   ├── 04_cohort_retention.sql
│   └── 05_rfm_analysis.sql
│
├── powerbi/
│   ├── Ecommerce_Cohort_Analysis.pbix
│   ├── sales_dashboard.png
│   └── retention_dashboard.png
│
├── Ecommerce-Cohort-Analysis.xlsx
├── requirements.txt
└── README.md
```

*The structure above describes the intended organization. Keep only the files and folders that actually exist in your repository.*

## 🚀 Getting Started

### Prerequisites

- Python 3
- Microsoft Power BI Desktop
- A compatible SQL environment, if required by the scripts

### 1. Clone the Repository

```bash
git clone https://github.com/yaswanth-2124/Ecommerce-Cohort-Analysis.git
cd Ecommerce-Cohort-Analysis
```

Alternatively, download the project as a ZIP file from GitHub.

### 2. Install Dependencies

Install the required Python libraries:

```bash
pip install pandas numpy matplotlib openpyxl
```

### 3. Prepare the Dataset

Place the Excel dataset in the expected project directory and verify that the column names match those used in the Python scripts.

### 4. Run the Python Scripts

Run the scripts from the project root directory after confirming their input paths and database configuration:

```bash
python src/data_cleaning.py
python src/load_to_sqlite.py
python src/export_sql_results.py
```

### 5. Explore the SQL Analysis

Open the SQL files in the `sql/` directory and execute them in the database environment configured for the project.

### 6. Open the Power BI Dashboard

Open `Ecommerce_Cohort_Analysis.pbix` in Microsoft Power BI Desktop.

If prompted, update the data source paths to match your local environment.

## 💡 Business Value

This project demonstrates how transaction data can help businesses:

- Monitor sales performance and revenue trends.
- Understand customer purchasing patterns.
- Evaluate customer retention over time.
- Identify differences in customer value.
- Support customer engagement and business reporting decisions.

## 👨‍💻 Author

**Yaswanth Sai Vangala**

GitHub: [@yaswanth-2124](https://github.com/yaswanth-2124)

**Project Repository:** [E-Commerce Sales & Customer Cohort Analysis](https://github.com/yaswanth-2124/Ecommerce-Cohort-Analysis)

---
⭐ If you find this project useful, feel free to explore the repository.

*Created as a data analytics portfolio project.*
