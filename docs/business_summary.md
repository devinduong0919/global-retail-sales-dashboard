# Global Retail Sales Performance Dashboard - Business Summary

## Executive Summary

This project analyzes sales, profit, customer, product, channel, and regional performance for a fictitious global electronics retailer. The objective is to create an end-to-end analyst workflow that converts raw transactional data into business-ready insights and dashboard outputs.

## Business Problem

Leadership needs a consolidated view of sales performance across products, customers, stores, and channels. The company wants to understand which categories are driving performance, where regional opportunities exist, and whether online and in-store channels show different trends.

## Data Used

The analysis uses a multi-table retail dataset containing:

- Sales transactions
- Product details
- Customer demographics and geography
- Store locations
- Currency exchange rates

## Methodology

1. Loaded raw CSV files into SQLite staging tables.
2. Created cleaned dimension tables for customers, products, and stores.
3. Built a sales fact table with calculated revenue, cost, profit, profit margin, delivery days, and channel.
4. Created dashboard-ready SQL views for executive summary, monthly trends, product performance, regional performance, store performance, customer segments, and order detail.
5. Designed Tableau and Power BI dashboard specifications around executive KPIs and stakeholder questions.

## Key KPIs

- Total Revenue
- Total Profit
- Profit Margin
- Total Orders
- Average Order Value
- Total Quantity Sold
- Average Delivery Days
- Revenue per Customer

## Recommended Dashboard Insights

When Devin completes the analysis with the full dataset, the final dashboard should summarize:

1. Revenue and profit trends over time.
2. Product categories and brands with the strongest sales and margins.
3. Countries and stores contributing the most revenue.
4. Differences between online and in-store performance.
5. Customer segments with higher revenue per customer.
6. Product or regional areas where revenue is high but profit margin is weak.

## Recommended Business Actions

The final recommendations should be based on the full dataset, but likely action areas include:

1. Prioritize high-margin categories in regions with strong demand.
2. Investigate low-margin products that produce high sales volume but weak profit.
3. Improve online and in-store channel strategy based on AOV and profit differences.
4. Use regional performance trends to guide inventory and marketing decisions.
5. Monitor delivery time trends as a customer experience metric.

## Portfolio Value

This project demonstrates skills directly relevant to Data Analyst and BI Analyst roles:

- SQL data modeling
- Data cleaning and transformation
- KPI development
- Dashboard planning
- Tableau and Power BI readiness
- Business communication and recommendation writing
