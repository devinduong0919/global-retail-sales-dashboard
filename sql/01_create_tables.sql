PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS stg_customers;
DROP TABLE IF EXISTS stg_products;
DROP TABLE IF EXISTS stg_stores;
DROP TABLE IF EXISTS stg_sales;
DROP TABLE IF EXISTS stg_exchange_rates;

DROP TABLE IF EXISTS fact_sales;
DROP TABLE IF EXISTS dim_customer;
DROP TABLE IF EXISTS dim_product;
DROP TABLE IF EXISTS dim_store;

CREATE TABLE stg_customers (
    "CustomerKey" INTEGER,
    "Gender" TEXT,
    "Name" TEXT,
    "City" TEXT,
    "State Code" TEXT,
    "State" TEXT,
    "Zip Code" TEXT,
    "Country" TEXT,
    "Continent" TEXT,
    "Birthday" TEXT
);

CREATE TABLE stg_products (
    "ProductKey" INTEGER,
    "Product Name" TEXT,
    "Brand" TEXT,
    "Color" TEXT,
    "Unit Cost USD" TEXT,
    "Unit Price USD" TEXT,
    "SubcategoryKey" INTEGER,
    "Subcategory" TEXT,
    "CategoryKey" INTEGER,
    "Category" TEXT
);

CREATE TABLE stg_stores (
    "StoreKey" INTEGER,
    "Country" TEXT,
    "State" TEXT,
    "Square Meters" TEXT,
    "Open Date" TEXT
);

CREATE TABLE stg_sales (
    "Order Number" TEXT,
    "Line Item" INTEGER,
    "Order Date" TEXT,
    "Delivery Date" TEXT,
    "CustomerKey" INTEGER,
    "StoreKey" INTEGER,
    "ProductKey" INTEGER,
    "Quantity" INTEGER,
    "Currency Code" TEXT
);

CREATE TABLE stg_exchange_rates (
    "Date" TEXT,
    "Currency" TEXT,
    "Exchange" REAL
);

CREATE TABLE dim_customer (
    customer_key INTEGER PRIMARY KEY,
    gender TEXT,
    customer_name TEXT,
    city TEXT,
    state_code TEXT,
    state TEXT,
    zip_code TEXT,
    country TEXT,
    continent TEXT,
    birthday DATE,
    age_group TEXT
);

CREATE TABLE dim_product (
    product_key INTEGER PRIMARY KEY,
    product_name TEXT,
    brand TEXT,
    color TEXT,
    unit_cost_usd REAL,
    unit_price_usd REAL,
    subcategory_key INTEGER,
    subcategory TEXT,
    category_key INTEGER,
    category TEXT
);

CREATE TABLE dim_store (
    store_key INTEGER PRIMARY KEY,
    country TEXT,
    state TEXT,
    square_meters REAL,
    open_date DATE,
    channel TEXT
);

CREATE TABLE fact_sales (
    sale_id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_number TEXT,
    line_item INTEGER,
    order_date DATE,
    delivery_date DATE,
    customer_key INTEGER,
    store_key INTEGER,
    product_key INTEGER,
    quantity INTEGER,
    currency_code TEXT,
    exchange_rate REAL,
    unit_cost_usd REAL,
    unit_price_usd REAL,
    revenue_usd REAL,
    cost_usd REAL,
    profit_usd REAL,
    profit_margin REAL,
    delivery_days INTEGER,
    channel TEXT,
    FOREIGN KEY (customer_key) REFERENCES dim_customer(customer_key),
    FOREIGN KEY (store_key) REFERENCES dim_store(store_key),
    FOREIGN KEY (product_key) REFERENCES dim_product(product_key)
);
