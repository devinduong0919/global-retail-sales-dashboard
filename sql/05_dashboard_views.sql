DROP VIEW IF EXISTS vw_executive_summary;
DROP VIEW IF EXISTS vw_monthly_sales;
DROP VIEW IF EXISTS vw_product_performance;
DROP VIEW IF EXISTS vw_region_performance;
DROP VIEW IF EXISTS vw_store_performance;
DROP VIEW IF EXISTS vw_customer_segments;
DROP VIEW IF EXISTS vw_order_detail;

CREATE VIEW vw_executive_summary AS
SELECT
    ROUND(SUM(revenue_usd), 2) AS total_revenue_usd,
    ROUND(SUM(profit_usd), 2) AS total_profit_usd,
    ROUND(SUM(profit_usd) / NULLIF(SUM(revenue_usd), 0), 4) AS profit_margin,
    COUNT(DISTINCT order_number) AS total_orders,
    SUM(quantity) AS total_quantity_sold,
    ROUND(SUM(revenue_usd) / COUNT(DISTINCT order_number), 2) AS average_order_value,
    ROUND(AVG(delivery_days), 2) AS average_delivery_days,
    COUNT(DISTINCT customer_key) AS unique_customers,
    COUNT(DISTINCT product_key) AS products_sold
FROM fact_sales;

CREATE VIEW vw_monthly_sales AS
SELECT
    strftime('%Y-%m', f.order_date) AS order_month,
    CAST(strftime('%Y', f.order_date) AS INTEGER) AS order_year,
    CAST(strftime('%m', f.order_date) AS INTEGER) AS order_month_number,
    f.channel,
    ROUND(SUM(f.revenue_usd), 2) AS revenue_usd,
    ROUND(SUM(f.profit_usd), 2) AS profit_usd,
    ROUND(SUM(f.profit_usd) / NULLIF(SUM(f.revenue_usd), 0), 4) AS profit_margin,
    COUNT(DISTINCT f.order_number) AS orders,
    SUM(f.quantity) AS quantity_sold,
    ROUND(SUM(f.revenue_usd) / COUNT(DISTINCT f.order_number), 2) AS average_order_value,
    ROUND(AVG(f.delivery_days), 2) AS average_delivery_days
FROM fact_sales f
GROUP BY strftime('%Y-%m', f.order_date), f.channel;

CREATE VIEW vw_product_performance AS
SELECT
    p.category,
    p.subcategory,
    p.brand,
    p.product_name,
    ROUND(SUM(f.revenue_usd), 2) AS revenue_usd,
    ROUND(SUM(f.profit_usd), 2) AS profit_usd,
    ROUND(SUM(f.profit_usd) / NULLIF(SUM(f.revenue_usd), 0), 4) AS profit_margin,
    COUNT(DISTINCT f.order_number) AS orders,
    SUM(f.quantity) AS quantity_sold,
    ROUND(SUM(f.revenue_usd) / NULLIF(SUM(f.quantity), 0), 2) AS average_selling_price
FROM fact_sales f
JOIN dim_product p ON f.product_key = p.product_key
GROUP BY p.category, p.subcategory, p.brand, p.product_name;

CREATE VIEW vw_region_performance AS
SELECT
    c.continent,
    c.country,
    c.state,
    ROUND(SUM(f.revenue_usd), 2) AS revenue_usd,
    ROUND(SUM(f.profit_usd), 2) AS profit_usd,
    ROUND(SUM(f.profit_usd) / NULLIF(SUM(f.revenue_usd), 0), 4) AS profit_margin,
    COUNT(DISTINCT f.order_number) AS orders,
    COUNT(DISTINCT f.customer_key) AS unique_customers,
    ROUND(SUM(f.revenue_usd) / COUNT(DISTINCT f.customer_key), 2) AS revenue_per_customer
FROM fact_sales f
JOIN dim_customer c ON f.customer_key = c.customer_key
GROUP BY c.continent, c.country, c.state;

CREATE VIEW vw_store_performance AS
SELECT
    s.store_key,
    s.country AS store_country,
    s.state AS store_state,
    s.channel,
    s.square_meters,
    s.open_date,
    ROUND(SUM(f.revenue_usd), 2) AS revenue_usd,
    ROUND(SUM(f.profit_usd), 2) AS profit_usd,
    ROUND(SUM(f.profit_usd) / NULLIF(SUM(f.revenue_usd), 0), 4) AS profit_margin,
    COUNT(DISTINCT f.order_number) AS orders,
    SUM(f.quantity) AS quantity_sold,
    ROUND(AVG(f.delivery_days), 2) AS average_delivery_days
FROM fact_sales f
JOIN dim_store s ON f.store_key = s.store_key
GROUP BY s.store_key, s.country, s.state, s.channel, s.square_meters, s.open_date;

CREATE VIEW vw_customer_segments AS
SELECT
    c.age_group,
    c.gender,
    c.continent,
    c.country,
    ROUND(SUM(f.revenue_usd), 2) AS revenue_usd,
    ROUND(SUM(f.profit_usd), 2) AS profit_usd,
    ROUND(SUM(f.profit_usd) / NULLIF(SUM(f.revenue_usd), 0), 4) AS profit_margin,
    COUNT(DISTINCT f.customer_key) AS unique_customers,
    COUNT(DISTINCT f.order_number) AS orders,
    ROUND(SUM(f.revenue_usd) / COUNT(DISTINCT f.customer_key), 2) AS revenue_per_customer
FROM fact_sales f
JOIN dim_customer c ON f.customer_key = c.customer_key
GROUP BY c.age_group, c.gender, c.continent, c.country;

CREATE VIEW vw_order_detail AS
SELECT
    f.sale_id,
    f.order_number,
    f.line_item,
    f.order_date,
    f.delivery_date,
    f.delivery_days,
    f.channel,
    c.customer_key,
    c.gender,
    c.age_group,
    c.city AS customer_city,
    c.state AS customer_state,
    c.country AS customer_country,
    c.continent AS customer_continent,
    s.store_key,
    s.country AS store_country,
    s.state AS store_state,
    p.product_key,
    p.product_name,
    p.brand,
    p.category,
    p.subcategory,
    f.quantity,
    f.currency_code,
    f.exchange_rate,
    f.revenue_usd,
    f.cost_usd,
    f.profit_usd,
    f.profit_margin
FROM fact_sales f
JOIN dim_customer c ON f.customer_key = c.customer_key
JOIN dim_store s ON f.store_key = s.store_key
JOIN dim_product p ON f.product_key = p.product_key;
