# Power BI Dashboard Build Guide

## Recommended Data Source

Use `vw_order_detail.csv` for the main report model, then optionally load aggregate CSVs for QA or faster summary visuals.

Recommended import:

- `data/cleaned/vw_order_detail.csv`
- Optional: `data/cleaned/vw_monthly_sales.csv`
- Optional: `data/cleaned/vw_product_performance.csv`
- Optional: `data/cleaned/vw_region_performance.csv`

## Model Setup

After loading `vw_order_detail.csv`:

1. Set `order_date` and `delivery_date` as Date fields.
2. Set `revenue_usd`, `cost_usd`, and `profit_usd` as Decimal Number.
3. Set `profit_margin` as Decimal Number and format as Percentage.
4. Create a Date table using the DAX in `dax_measures.md`.
5. Create a relationship from `Date[Date]` to `vw_order_detail[order_date]`.

## Report Pages

### Page 1: Executive Overview

Visuals:

- Cards: Total Revenue, Total Profit, Profit Margin, Total Orders, AOV, Average Delivery Days
- Line chart: Revenue by Month
- Column chart: Revenue by Product Category
- Bar chart: Revenue by Country
- Donut or bar chart: Revenue by Channel
- Slicers: Date, Channel, Category, Country

### Page 2: Product Performance

Visuals:

- Matrix: Category > Subcategory > Product Name with Revenue, Profit, Margin, Quantity
- Bar chart: Top 10 Products by Revenue
- Bar chart: Profit Margin by Category
- Scatter plot: Revenue vs Profit by Product
- Slicers: Category, Brand, Channel

### Page 3: Customer and Region Analysis

Visuals:

- Map or filled map: Revenue by Country
- Bar chart: Revenue by Age Group
- Bar chart: Revenue by Gender
- Table: Country, Customers, Orders, Revenue, Revenue per Customer
- Slicers: Continent, Country, Age Group, Gender

## Publishing

1. Save the Power BI file as `global_retail_dashboard.pbix`.
2. Add the `.pbix` file to `powerbi/` if file size is manageable.
3. Export a screenshot and save it as `images/dashboard_preview.png`.
4. Add a note in the README with key insights and the dashboard file location.
