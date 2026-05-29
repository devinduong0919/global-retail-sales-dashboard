# Tableau Calculated Fields

Use these calculated fields if you connect directly to `vw_order_detail.csv`.

## Total Revenue

```tableau
SUM([revenue_usd])
```

## Total Profit

```tableau
SUM([profit_usd])
```

## Profit Margin

```tableau
SUM([profit_usd]) / SUM([revenue_usd])
```

## Average Order Value

```tableau
SUM([revenue_usd]) / COUNTD([order_number])
```

## Total Orders

```tableau
COUNTD([order_number])
```

## Total Quantity Sold

```tableau
SUM([quantity])
```

## Average Delivery Days

```tableau
AVG([delivery_days])
```

## Order Month

```tableau
DATETRUNC('month', [order_date])
```

## Revenue per Customer

```tableau
SUM([revenue_usd]) / COUNTD([customer_key])
```
