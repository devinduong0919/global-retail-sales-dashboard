# Tableau Dashboard Build Guide

## Data Source

Use the CSV files exported to `data/cleaned/`:

- `vw_executive_summary.csv`
- `vw_monthly_sales.csv`
- `vw_product_performance.csv`
- `vw_region_performance.csv`
- `vw_store_performance.csv`
- `vw_customer_segments.csv`
- `vw_order_detail.csv`

For a cleaner Tableau model, start with `vw_order_detail.csv` as the primary table. Use the aggregate views for validation and faster KPI checks.

## Dashboard Pages

### Page 1: Executive Overview

Purpose: Give leadership a fast view of overall performance.

Recommended visuals:

1. KPI cards
   - Total Revenue
   - Total Profit
   - Profit Margin
   - Total Orders
   - Average Order Value
   - Average Delivery Days

2. Monthly revenue and profit trend
   - X-axis: Order Month
   - Y-axis: Revenue USD and Profit USD

3. Revenue by channel
   - Channel: Online vs In-Store
   - Metric: Revenue USD

4. Revenue by country or region
   - Country / Continent
   - Metric: Revenue USD

5. Top product categories
   - Category
   - Revenue USD and Profit Margin

Recommended filters:

- Order Date
- Channel
- Category
- Country

### Page 2: Product Performance

Purpose: Identify which products and categories drive revenue and profit.

Recommended visuals:

1. Revenue and profit by category
2. Top 10 products by revenue
3. Profit margin by category
4. Quantity sold by subcategory
5. Product detail table with revenue, profit, quantity, and margin

Recommended filters:

- Category
- Brand
- Channel
- Country

### Page 3: Customer and Region Analysis

Purpose: Understand customer and geographic trends.

Recommended visuals:

1. Revenue by country / state
2. Revenue by age group
3. Revenue by gender
4. Customers by continent and country
5. Revenue per customer by segment

Recommended filters:

- Continent
- Country
- Age Group
- Gender

## Formatting Tips

- Use concise chart titles that answer the business question.
- Format revenue and profit as currency.
- Format profit margin as percentage.
- Keep the executive page simple and scannable.
- Use dashboard actions to filter product and region details from summary charts.

## Publish Instructions

1. Save workbook as `.twbx` locally.
2. Publish to Tableau Public.
3. Add the Tableau Public link to the GitHub README.
4. Add a dashboard screenshot to `images/dashboard_preview.png`.
