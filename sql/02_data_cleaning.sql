PRAGMA foreign_keys = OFF;

DELETE FROM fact_sales;
DELETE FROM dim_customer;
DELETE FROM dim_product;
DELETE FROM dim_store;

INSERT INTO dim_customer (
    customer_key, gender, customer_name, city, state_code, state, zip_code, country, continent, birthday, age_group
)
SELECT DISTINCT
    "CustomerKey" AS customer_key,
    TRIM("Gender") AS gender,
    TRIM("Name") AS customer_name,
    TRIM("City") AS city,
    TRIM("State Code") AS state_code,
    TRIM("State") AS state,
    CAST("Zip Code" AS TEXT) AS zip_code,
    TRIM("Country") AS country,
    TRIM("Continent") AS continent,
    DATE("Birthday") AS birthday,
    CASE
        WHEN CAST((julianday('2021-12-31') - julianday("Birthday")) / 365.25 AS INTEGER) < 25 THEN 'Under 25'
        WHEN CAST((julianday('2021-12-31') - julianday("Birthday")) / 365.25 AS INTEGER) BETWEEN 25 AND 34 THEN '25-34'
        WHEN CAST((julianday('2021-12-31') - julianday("Birthday")) / 365.25 AS INTEGER) BETWEEN 35 AND 44 THEN '35-44'
        WHEN CAST((julianday('2021-12-31') - julianday("Birthday")) / 365.25 AS INTEGER) BETWEEN 45 AND 54 THEN '45-54'
        WHEN CAST((julianday('2021-12-31') - julianday("Birthday")) / 365.25 AS INTEGER) BETWEEN 55 AND 64 THEN '55-64'
        ELSE '65+'
    END AS age_group
FROM stg_customers
WHERE "CustomerKey" IS NOT NULL;

INSERT INTO dim_product (
    product_key, product_name, brand, color, unit_cost_usd, unit_price_usd, subcategory_key, subcategory, category_key, category
)
SELECT DISTINCT
    "ProductKey" AS product_key,
    TRIM("Product Name") AS product_name,
    TRIM("Brand") AS brand,
    TRIM("Color") AS color,
    CAST(REPLACE(REPLACE("Unit Cost USD", '$', ''), ',', '') AS REAL) AS unit_cost_usd,
    CAST(REPLACE(REPLACE("Unit Price USD", '$', ''), ',', '') AS REAL) AS unit_price_usd,
    "SubcategoryKey" AS subcategory_key,
    TRIM("Subcategory") AS subcategory,
    "CategoryKey" AS category_key,
    TRIM("Category") AS category
FROM stg_products
WHERE "ProductKey" IS NOT NULL;

INSERT INTO dim_store (
    store_key, country, state, square_meters, open_date, channel
)
SELECT DISTINCT
    "StoreKey" AS store_key,
    TRIM("Country") AS country,
    TRIM("State") AS state,
    CAST(NULLIF("Square Meters", '') AS REAL) AS square_meters,
    DATE("Open Date") AS open_date,
    CASE WHEN "StoreKey" = 0 THEN 'Online' ELSE 'In-Store' END AS channel
FROM stg_stores
WHERE "StoreKey" IS NOT NULL;

INSERT INTO fact_sales (
    order_number, line_item, order_date, delivery_date, customer_key, store_key, product_key, quantity,
    currency_code, exchange_rate, unit_cost_usd, unit_price_usd, revenue_usd, cost_usd, profit_usd,
    profit_margin, delivery_days, channel
)
SELECT
    s."Order Number" AS order_number,
    s."Line Item" AS line_item,
    DATE(s."Order Date") AS order_date,
    DATE(s."Delivery Date") AS delivery_date,
    s."CustomerKey" AS customer_key,
    s."StoreKey" AS store_key,
    s."ProductKey" AS product_key,
    CAST(s."Quantity" AS INTEGER) AS quantity,
    s."Currency Code" AS currency_code,
    COALESCE(er."Exchange", 1.0) AS exchange_rate,
    p.unit_cost_usd,
    p.unit_price_usd,
    ROUND(CAST(s."Quantity" AS INTEGER) * p.unit_price_usd * COALESCE(er."Exchange", 1.0), 2) AS revenue_usd,
    ROUND(CAST(s."Quantity" AS INTEGER) * p.unit_cost_usd, 2) AS cost_usd,
    ROUND((CAST(s."Quantity" AS INTEGER) * p.unit_price_usd * COALESCE(er."Exchange", 1.0)) - (CAST(s."Quantity" AS INTEGER) * p.unit_cost_usd), 2) AS profit_usd,
    CASE
        WHEN CAST(s."Quantity" AS INTEGER) * p.unit_price_usd * COALESCE(er."Exchange", 1.0) = 0 THEN NULL
        ELSE ROUND(((CAST(s."Quantity" AS INTEGER) * p.unit_price_usd * COALESCE(er."Exchange", 1.0)) - (CAST(s."Quantity" AS INTEGER) * p.unit_cost_usd)) / (CAST(s."Quantity" AS INTEGER) * p.unit_price_usd * COALESCE(er."Exchange", 1.0)), 4)
    END AS profit_margin,
    CAST(julianday(DATE(s."Delivery Date")) - julianday(DATE(s."Order Date")) AS INTEGER) AS delivery_days,
    CASE WHEN s."StoreKey" = 0 THEN 'Online' ELSE 'In-Store' END AS channel
FROM stg_sales s
LEFT JOIN dim_product p
    ON s."ProductKey" = p.product_key
LEFT JOIN stg_exchange_rates er
    ON DATE(s."Order Date") = DATE(er."Date")
    AND s."Currency Code" = er."Currency"
WHERE s."Order Number" IS NOT NULL;

PRAGMA foreign_keys = ON;
