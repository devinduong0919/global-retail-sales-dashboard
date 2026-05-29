-- Row counts by table
SELECT 'stg_customers' AS table_name, COUNT(*) AS row_count FROM stg_customers
UNION ALL SELECT 'stg_products', COUNT(*) FROM stg_products
UNION ALL SELECT 'stg_stores', COUNT(*) FROM stg_stores
UNION ALL SELECT 'stg_sales', COUNT(*) FROM stg_sales
UNION ALL SELECT 'stg_exchange_rates', COUNT(*) FROM stg_exchange_rates
UNION ALL SELECT 'dim_customer', COUNT(*) FROM dim_customer
UNION ALL SELECT 'dim_product', COUNT(*) FROM dim_product
UNION ALL SELECT 'dim_store', COUNT(*) FROM dim_store
UNION ALL SELECT 'fact_sales', COUNT(*) FROM fact_sales;

-- Missing dimension keys in fact table
SELECT
    SUM(CASE WHEN c.customer_key IS NULL THEN 1 ELSE 0 END) AS missing_customers,
    SUM(CASE WHEN p.product_key IS NULL THEN 1 ELSE 0 END) AS missing_products,
    SUM(CASE WHEN s.store_key IS NULL THEN 1 ELSE 0 END) AS missing_stores
FROM fact_sales f
LEFT JOIN dim_customer c ON f.customer_key = c.customer_key
LEFT JOIN dim_product p ON f.product_key = p.product_key
LEFT JOIN dim_store s ON f.store_key = s.store_key;

-- Negative profit lines to investigate
SELECT
    order_number,
    product_key,
    revenue_usd,
    cost_usd,
    profit_usd
FROM fact_sales
WHERE profit_usd < 0
ORDER BY profit_usd ASC
LIMIT 25;

-- Date quality checks
SELECT
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date,
    MIN(delivery_days) AS min_delivery_days,
    MAX(delivery_days) AS max_delivery_days
FROM fact_sales;
