# The Power BI page

How the page in [report_page.png](../report/report_page.png) was made in Power BI Desktop.

## 1. Clean the two files in Power Query

`data/late_orders.csv`, one row per order:

- Check the column types: text for the order ID, dates for the month and the two days, and whole numbers for `late` and the review score.
- Add `Year`, taken from `purchase_month`.
- Add `Delivery`, which says "Late" when `late` is 1 and "On time" when it's 0.

`data/order_types.csv`, one row per order and product type:

- Use the first row as the column names.
- Leave out products with no type, which are called "unknown".
- Make the names readable: swap underscores for spaces, capitalize each word and fix the spelling of "Confort".

## 2. Link the two tables

`order_id` links one row in `late_orders` to one or more rows in `order_types`. The link filters both ways, so a product type can filter the orders.

## 3. Write the measures

```
Orders = COUNTROWS(late_orders)
Late orders = SUM(late_orders[late])
Late rate = DIVIDE([Late orders], [Orders])
Average score = AVERAGE(late_orders[review_score])
Late rate (300+ orders) = IF([Orders] >= 300, [Late rate])
```

The last measure stays blank for product types with fewer than 300 orders, so they can't reach the top ten.

## 4. Build the page

- Four numbers across the top.
- A line for the late rate by month. It starts in January 2017, because 2016 has only 267 orders.
- Bars for the average score of late and on-time orders.
- Bars for the ten product types with the highest late rate.
- Buttons for 2017 and 2018.

## 5. Check the numbers

Every number on the page was compared with the results of [11_report_numbers.sql](11_report_numbers.sql). The numbers behind the 2017 and 2018 buttons were compared too, using the same queries on one year's orders.
