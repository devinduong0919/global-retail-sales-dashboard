 Global Retail Sales Performance Dashboard

## Project Overview

This project analyzes sales performance for a fictitious global electronics retailer. The goal is to show an end-to-end data analyst workflow: import raw CSV files, model the data with SQL, create KPI-ready dashboard views, and build executive dashboards in Tableau and Power BI.

The project is designed for a data analyst portfolio and emphasizes business-facing analysis, SQL logic, KPI definition, dashboard design, and recommendations.

## Business Questions

1. How are revenue, profit, order volume, and average order value trending over time?
2. Which product categories, brands, and products are driving the most revenue and profit?
3. Which regions, countries, and stores are outperforming or underperforming?
4. Is there a difference between online and in-store performance?
5. What actions should management take to improve growth and profitability?

## Dataset

Primary dataset: Maven Analytics Global Electronics Retailer dataset.

The source dataset contains multiple CSV tables with transactions, products, customers, stores, and exchange rates. It is a public sample dataset originally sourced from Microsoft and is listed by Maven Analytics as Public Domain.

This repo includes small sample CSVs in `data/raw_sample/` so the SQL workflow can be tested immediately. For the final portfolio version, download the full dataset and place the CSV files in `data/raw/`.

Expected raw files:

- `Customers.csv`
- `Products.csv`
- `Sales.csv`
- `Stores.csv`
- `Exchange_Rates.csv`
- `Data_Dictionary.csv`

## Tools Used

- SQL / SQLite for data modeling, cleaning, KPI logic, and dashboard views
- Tableau for executive dashboarding and interactive business analysis
- Power BI for semantic modeling, DAX measures, and report design
- Python for loading CSVs into SQLite and exporting dashboard-ready CSV views
- GitHub for project documentation and portfolio presentation

## Repository Structure

```text
global-retail-sales-dashboard/
├── README.md
├── data/
│   ├── raw/                 # Place full Maven CSVs here
│   ├── raw_sample/          # Small sample dataset for testing
│   └── cleaned/             # Exported dashboard-ready CSVs
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_data_cleaning.sql
│   ├── 03_sales_kpis.sql
│   ├── 04_analysis_queries.sql
│   ├── 05_dashboard_views.sql
│   └── 06_validation_checks.sql
├── python/
│   ├── load_csv_to_sqlite.py
│   └── export_dashboard_views.py
├── tableau/
│   ├── dashboard_build_guide.md
│   ├── calculated_fields.md
│   └── dashboard_wireframe.md
├── powerbi/
│   ├── dashboard_build_guide.md
│   ├── dax_measures.md
│   └── data_model_notes.md
├── docs/
│   ├── business_summary.md
│   ├── business_summary.pdf
│   ├── resume_bullets.md
│   └── project_checklist.md
└── images/
    └── dashboard_preview.png
```

## How to Run the Project

### 1. Install Python dependencies

```bash
pip install -r requirements.txt
```

### 2. Load CSVs into SQLite

To test with sample data:

```bash
python python/load_csv_to_sqlite.py --input-dir data/raw_sample --db data/global_retail.db
```

For the full Maven dataset:

```bash
python python/load_csv_to_sqlite.py --input-dir data/raw --db data/global_retail.db
```

### 3. Export dashboard views

```bash
python python/export_dashboard_views.py --db data/global_retail.db --output-dir data/cleaned
```

### 4. Build dashboards

Use the exported CSVs in `data/cleaned/`:

- Tableau: follow `tableau/dashboard_build_guide.md`
- Power BI: follow `powerbi/dashboard_build_guide.md`

## Key KPIs

- Total Revenue
- Total Profit
- Profit Margin
- Total Orders
- Total Quantity Sold
- Average Order Value
- Average Delivery Days
- Revenue by Month
- Revenue and Profit by Category
- Revenue and Profit by Country
- Online vs In-Store Revenue
- Top Products by Revenue and Profit

## Portfolio Positioning

This project demonstrates:

- SQL joins across a multi-table relational dataset
- Data cleaning and transformation
- KPI design and business metric logic
- Dashboard-ready views for BI tools
- Tableau and Power BI dashboard planning
- Business recommendations based on trends and segments

## Suggested Resume Bullet

**Global Retail Sales Performance Dashboard | SQL, Tableau, Power BI**

- Built a SQL-based retail analytics workflow to clean, join, and model sales, product, customer, store, and exchange-rate data for executive reporting.
- Developed Tableau and Power BI dashboard specifications tracking revenue, profit margin, order volume, AOV, delivery performance, regional trends, and product category performance.
- Translated sales and profitability patterns into business recommendations for pricing, inventory, channel strategy, and regional growth.

## Dashboard Screenshot Views

### Tableau-Style Executive Dashboard

![Tableau Dashboard Screenshot](tableau/dashboard_screenshot.png)

### Power BI-Style KPI Report

![Power BI Dashboard Screenshot](powerbi/dashboard_screenshot.png)

These are static PNG dashboard views generated from the SQL-cleaned project outputs. Native Tableau and Power BI files can be added later as `tableau/global_retail_sales_dashboard.twbx` and `powerbi/global_retail_sales_dashboard.pbix`.
