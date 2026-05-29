-- Product category performance
SELECT
    p.category,
    p.subcategory,
    ROUND(SUM(f.revenue_usd), 2) AS revenue_usd,
    ROUND(SUM(f.profit_usd), 2) AS profit_usd,
    ROUND(SUM(f.profit_usd) / NULLIF(SUM(f.revenue_usd), 0), 4) AS profit_margin,
    COUNT(DISTINCT f.order_number) AS orders,
    SUM(f.quantity) AS quantity_sold
FROM fact_sales f
JOIN dim_product p ON f.product_key = p.product_key
GROUP BY p.category, p.subcategory
ORDER BY revenue_usd DESC;

-- Top products by revenue
SELECT
    p.product_name,
    p.brand,
    p.category,
    ROUND(SUM(f.revenue_usd), 2) AS revenue_usd,
    ROUND(SUM(f.profit_usd), 2) AS profit_usd,
    SUM(f.quantity) AS quantity_sold
FROM fact_sales f
JOIN dim_product p ON f.product_key = p.product_key
GROUP BY p.product_key, p.product_name, p.brand, p.category
ORDER BY revenue_usd DESC
LIMIT 20;

-- Geographic performance by customer country
SELECT
    c.continent,
    c.country,
    ROUND(SUM(f.revenue_usd), 2) AS revenue_usd,
    ROUND(SUM(f.profit_usd), 2) AS profit_usd,
    COUNT(DISTINCT f.order_number) AS orders,
    COUNT(DISTINCT f.customer_key) AS customers,
    ROUND(SUM(f.revenue_usd) / COUNT(DISTINCT f.customer_key), 2) AS revenue_per_customer
FROM fact_sales f
JOIN dim_customer c ON f.customer_key = c.customer_key
GROUP BY c.continent, c.country
ORDER BY revenue_usd DESC;

-- Store performance
SELECT
    s.store_key,
    s.country,
    s.state,
    s.channel,
    ROUND(SUM(f.revenue_usd), 2) AS revenue_usd,
    ROUND(SUM(f.profit_usd), 2) AS profit_usd,
    COUNT(DISTINCT f.order_number) AS orders,
    ROUND(AVG(f.delivery_days), 2) AS average_delivery_days
FROM fact_sales f
JOIN dim_store s ON f.store_key = s.store_key
GROUP BY s.store_key, s.country, s.state, s.channel
ORDER BY revenue_usd DESC;

-- Customer segment performance
SELECT
    c.age_group,
    c.gender,
    ROUND(SUM(f.revenue_usd), 2) AS revenue_usd,
    ROUND(SUM(f.profit_usd), 2) AS profit_usd,
    COUNT(DISTINCT f.customer_key) AS customers,
    COUNT(DISTINCT f.order_number) AS orders,
    ROUND(SUM(f.revenue_usd) / COUNT(DISTINCT f.customer_key), 2) AS revenue_per_customer
FROM fact_sales f
JOIN dim_customer c ON f.customer_key = c.customer_key
GROUP BY c.age_group, c.gender
ORDER BY revenue_usd DESC;
