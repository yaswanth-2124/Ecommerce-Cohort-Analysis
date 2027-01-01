# 🛒 E-Commerce Sales & Customer Cohort Analysis

An end-to-end data analytics project focused on e-commerce sales performance, customer retention, cohort analysis, and RFM-based customer segmentation using Python, SQL, Excel, and Power BI.

The project transforms raw retail transaction data into structured datasets and interactive dashboards to help understand sales trends, customer purchasing behavior, and retention patterns.

## 📌 Project Overview

Understanding customer behavior and sales performance is essential for e-commerce businesses. This project analyzes online retail transactions to identify revenue trends, customer purchasing patterns, repeat purchases, cohort retention, and customer value segments.

The analysis combines data cleaning, SQL queries, customer analytics, and Power BI visualizations to present useful business insights.

## 🎯 Project Objectives

- Analyze overall e-commerce sales and revenue trends.
- Identify top-performing countries and revenue-generating markets.
- Understand customer purchasing behavior.
- Perform customer cohort and retention analysis.
- Segment customers using the RFM model.
- Build interactive Power BI dashboards for business reporting.
- Organize the analysis workflow using Python, SQL, Excel, and Power BI.

## 🧰 Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and preprocessing |
| Pandas | Data manipulation and analysis |
| SQL | Sales, customer, cohort, and RFM analysis |
| SQLite | Local database operations |
| Microsoft Excel | Spreadsheet-based data exploration |
| Power BI | Interactive dashboards and visualization |
| GitHub | Project documentation and version control |

## 📂 Project Structure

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
│   ├── E-Commerce Sales & Customer Analytics.png.png
│   ├── CUSTOMER VALUE & RFM SEGMENTATION ANALYSIS.png.png
│   └── Ecommerce_Cohort_Analysis.pbix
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

*Note: Keep this structure consistent with the actual files in your repository. If the Power BI file exists only in the root directory, remove the duplicate reference under `powerbi/`.*

## 📊 Power BI Dashboards

### 1. E-Commerce Sales & Customer Analytics

This dashboard presents an overview of e-commerce sales performance and customer analytics.

**Key analysis areas:**
- Sales and revenue performance
- Monthly revenue trends
- Country-level revenue analysis
- Customer purchasing patterns

![E-Commerce Sales and Customer Analytics](powerbi/E-Commerce%20Sales%20%26%20Customer%20Analytics.png.png)

### 2. Customer Value & RFM Segmentation Analysis

This dashboard focuses on customer value and RFM-based segmentation.

**Key analysis areas:**
- Customer segment distribution
- Customer counts by segment
- Recency, frequency, and monetary metrics
- Identification of customer groups for targeted marketing

![Customer Value and RFM Segmentation](powerbi/CUSTOMER%20VALUE%20%26%20RFM%20SEGMENTATION%20ANALYSIS.png.png)

## 🔍 Analysis Performed

### 1. Data Cleaning and Preprocessing

- Loaded retail transaction data for analysis.
- Prepared data for downstream analytical tasks.
- Used Python scripts to support data processing.
- Organized processed datasets for SQL and Power BI.

### 2. Sales and Revenue Analysis

- Examined monthly revenue trends.
- Analyzed revenue by country.
- Explored sales performance over time.
- Prepared summary datasets for reporting.

### 3. Customer Analysis

- Examined customer purchasing activity.
- Analyzed transaction frequency and monetary value.
- Prepared customer-level data for segmentation.

### 4. Cohort and Retention Analysis

- Grouped customers into cohorts based on their first purchase period.
- Examined customer activity across subsequent periods.
- Prepared cohort retention results for visualization.
- Used retention analysis to understand repeat purchasing behavior.

### 5. RFM Customer Segmentation

RFM stands for:

- **Recency:** How recently a customer made a purchase.
- **Frequency:** How often a customer purchased.
- **Monetary:** How much a customer spent.

RFM analysis helps categorize customers based on purchasing behavior and supports customer relationship management and targeted marketing strategies.

## 📁 Processed Datasets

| File | Description |
|---|---|
| `monthly_revenue.csv` | Monthly revenue summary |
| `country_revenue.csv` | Revenue grouped by country |
| `cohort_retention.csv` | Cohort retention analysis results |

These datasets support reporting and visualization. Their exact columns and calculation logic depend on the implemented processing scripts and SQL queries.

## ⚙️ Python Scripts

| Script | Purpose |
|---|---|
| `data_cleaning.py` | Data cleaning and preprocessing |
| `load_to_sqlite.py` | Loading data into an SQLite database |
| `export_sql_results.py` | Exporting SQL analysis results |

## 🗄️ SQL Analysis

The `sql/` directory contains queries organized by analytical topic:

- `01_revenue_analysis.sql` — revenue analysis
- `02_customer_analysis.sql` — customer analysis
- `03_cohort_analysis.sql` — cohort analysis
- `04_cohort_retention.sql` — customer retention analysis
- `05_rfm_analysis.sql` — RFM customer segmentation

## 🚀 How to Run the Project

### Prerequisites

Install the following software:

- Python 3
- Microsoft Power BI Desktop
- Microsoft Excel or a compatible spreadsheet application
- A code editor such as Visual Studio Code

### Step 1: Clone the Repository

```bash
git clone https://github.com/yaswanth-2124/Ecommerce-Cohort-Analysis.git
cd Ecommerce-Cohort-Analysis
```

### Step 2: Create a Virtual Environment (Recommended)

```bash
python -m venv .venv
```

Activate it on Windows:

```powershell
.venv\Scripts\Activate.ps1
```

### Step 3: Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 4: Prepare the Dataset

Place the original retail dataset in the location expected by the Python scripts. Update the input path in the scripts if necessary.

### Step 5: Run the Python Scripts

Run the scripts from the project root directory in the order required by their dependencies:

```bash
python src/data_cleaning.py
python src/load_to_sqlite.py
python src/export_sql_results.py
```

**Important:** These commands assume the scripts are configured to run from the project root and that their input paths and database dependencies are correctly set up.

### Step 6: Explore the SQL Queries

Open the `.sql` files in the `sql/` directory and execute them against the database configured for the project.

### Step 7: Open the Power BI Dashboard

Open `Ecommerce_Cohort_Analysis.pbix` in Power BI Desktop. If prompted, configure the dataset source paths and refresh the data.

## 💡 Business Applications

The analysis can help businesses:

- Monitor revenue trends and market performance.
- Understand customer retention patterns.
- Identify valuable customer segments.
- Support targeted marketing and customer engagement.
- Make data-informed decisions about customer relationship management.

These are potential applications of the analysis, not claims of measured business impact.

## 📈 Key Learnings

- Data cleaning and preprocessing with Python.
- SQL-based analytical workflows.
- Customer cohort and retention analysis.
- RFM-based customer segmentation.
- Building Power BI dashboards.
- Organizing an end-to-end analytics project.

## 🔮 Future Improvements

- Add predictive customer churn analysis.
- Automate data refresh and reporting.
- Include additional customer lifetime value metrics.
- Add more detailed product-level performance analysis.
- Improve dashboard interactivity with additional filters and drill-through pages.

## 👨‍💻 Author

**Yaswanth Sai Vangala**

GitHub: [yaswanth-2124](https://github.com/yaswanth-2124)

Project Repository: [Ecommerce-Cohort-Analysis](https://github.com/yaswanth-2124/Ecommerce-Cohort-Analysis)

---
⭐ If you find this project useful, feel free to explore the repository and its analysis files.

