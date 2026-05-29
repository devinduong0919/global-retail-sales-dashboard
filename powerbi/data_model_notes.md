# Power BI Data Model Notes

## Simple Model

For a portfolio project, the simplest model is to import `vw_order_detail.csv` and build measures on top of it. This keeps the report easy for recruiters to open and understand.

## Advanced Model

If Devin wants to show stronger BI modeling skills, he can import separate dimension and fact tables from the SQLite database:

- `fact_sales`
- `dim_customer`
- `dim_product`
- `dim_store`
- `Date`

Relationships:

- `fact_sales[customer_key]` to `dim_customer[customer_key]`
- `fact_sales[product_key]` to `dim_product[product_key]`
- `fact_sales[store_key]` to `dim_store[store_key]`
- `fact_sales[order_date]` to `Date[Date]`

Recommended direction: single-direction filters from dimensions to fact.

## Why This Matters

A clean model shows that Devin understands how BI tools work beyond drag-and-drop dashboarding. This is useful for Data Analyst and BI Analyst roles.
