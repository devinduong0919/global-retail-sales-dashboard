-- Executive KPI summary
SELECT
    ROUND(SUM(revenue_usd), 2) AS total_revenue_usd,
    ROUND(SUM(profit_usd), 2) AS total_profit_usd,
    COUNT(DISTINCT order_number) AS total_orders,
    SUM(quantity) AS total_quantity_sold,
    ROUND(SUM(revenue_usd) / COUNT(DISTINCT order_number), 2) AS average_order_value,
    ROUND(SUM(profit_usd) / NULLIF(SUM(revenue_usd), 0), 4) AS profit_margin,
    ROUND(AVG(delivery_days), 2) AS average_delivery_days
FROM fact_sales;

-- Monthly revenue and profit trend
SELECT
    strftime('%Y-%m', order_date) AS order_month,
    ROUND(SUM(revenue_usd), 2) AS revenue_usd,
    ROUND(SUM(profit_usd), 2) AS profit_usd,
    COUNT(DISTINCT order_number) AS orders,
    SUM(quantity) AS quantity_sold,
    ROUND(SUM(revenue_usd) / COUNT(DISTINCT order_number), 2) AS average_order_value
FROM fact_sales
GROUP BY strftime('%Y-%m', order_date)
ORDER BY order_month;

-- Revenue split by channel
SELECT
    channel,
    ROUND(SUM(revenue_usd), 2) AS revenue_usd,
    ROUND(SUM(profit_usd), 2) AS profit_usd,
    COUNT(DISTINCT order_number) AS orders,
    ROUND(SUM(profit_usd) / NULLIF(SUM(revenue_usd), 0), 4) AS profit_margin
FROM fact_sales
GROUP BY channel
ORDER BY revenue_usd DESC;
