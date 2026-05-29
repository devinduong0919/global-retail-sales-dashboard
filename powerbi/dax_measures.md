# Power BI DAX Measures

Assumes the main imported table is named `vw_order_detail`.

## Date Table

```DAX
Date =
ADDCOLUMNS (
    CALENDAR ( MIN ( vw_order_detail[order_date] ), MAX ( vw_order_detail[order_date] ) ),
    "Year", YEAR ( [Date] ),
    "Month Number", MONTH ( [Date] ),
    "Month Name", FORMAT ( [Date], "MMM" ),
    "Year Month", FORMAT ( [Date], "YYYY-MM" )
)
```

## Core Measures

```DAX
Total Revenue = SUM ( vw_order_detail[revenue_usd] )
```

```DAX
Total Cost = SUM ( vw_order_detail[cost_usd] )
```

```DAX
Total Profit = SUM ( vw_order_detail[profit_usd] )
```

```DAX
Profit Margin = DIVIDE ( [Total Profit], [Total Revenue] )
```

```DAX
Total Orders = DISTINCTCOUNT ( vw_order_detail[order_number] )
```

```DAX
Total Customers = DISTINCTCOUNT ( vw_order_detail[customer_key] )
```

```DAX
Total Quantity Sold = SUM ( vw_order_detail[quantity] )
```

```DAX
Average Order Value = DIVIDE ( [Total Revenue], [Total Orders] )
```

```DAX
Average Delivery Days = AVERAGE ( vw_order_detail[delivery_days] )
```

```DAX
Revenue per Customer = DIVIDE ( [Total Revenue], [Total Customers] )
```

## Time Intelligence Measures

```DAX
Revenue Previous Month =
CALCULATE ( [Total Revenue], DATEADD ( 'Date'[Date], -1, MONTH ) )
```

```DAX
Revenue MoM Change = [Total Revenue] - [Revenue Previous Month]
```

```DAX
Revenue MoM % = DIVIDE ( [Revenue MoM Change], [Revenue Previous Month] )
```

```DAX
Profit Previous Month =
CALCULATE ( [Total Profit], DATEADD ( 'Date'[Date], -1, MONTH ) )
```

```DAX
Profit MoM % =
DIVIDE ( [Total Profit] - [Profit Previous Month], [Profit Previous Month] )
```

## Ranking Measures

```DAX
Product Revenue Rank =
RANKX ( ALL ( vw_order_detail[product_name] ), [Total Revenue], , DESC )
```

```DAX
Category Revenue Rank =
RANKX ( ALL ( vw_order_detail[category] ), [Total Revenue], , DESC )
```
