-- The numbers on the Power BI page and in the README, worked out in SQL.
-- Run one query at a time.
-- For one year's numbers, keep only that year's orders in queries 3, 4 and 5:
-- SUBSTR(purchase_month, 1, 4) = '2017'


-- 1. The four numbers across the top

SELECT
    COUNT(*) AS orders,
    SUM(late) AS late_orders,
    ROUND(100.0 * SUM(late) / COUNT(*), 1) AS late_rate,
    ROUND(AVG(review_score), 2) AS average_score
FROM late_orders;


-- 2. The same numbers for each year

SELECT
    SUBSTR(purchase_month, 1, 4) AS year,
    COUNT(*) AS orders,
    SUM(late) AS late_orders,
    ROUND(100.0 * SUM(late) / COUNT(*), 1) AS late_rate,
    ROUND(AVG(review_score), 2) AS average_score
FROM late_orders
GROUP BY year;


-- 3. Late rate for each month

SELECT
    purchase_month,
    COUNT(*) AS orders,
    SUM(late) AS late_orders,
    ROUND(100.0 * SUM(late) / COUNT(*), 1) AS late_rate
FROM late_orders
GROUP BY purchase_month
ORDER BY purchase_month;


-- 4. Average score for late and on-time orders

SELECT
    late,
    ROUND(AVG(review_score), 2) AS average_score
FROM late_orders
GROUP BY late;


-- 5. The ten product types that run late most often
-- Types with fewer than 300 orders and products with no type are left out.

SELECT
    product_type,
    COUNT(*) AS orders,
    SUM(late) AS late_orders,
    ROUND(100.0 * SUM(late) / COUNT(*), 1) AS late_rate
FROM order_types
INNER JOIN late_orders ON order_types.order_id = late_orders.order_id
WHERE product_type <> 'unknown'
GROUP BY product_type
HAVING COUNT(*) >= 300
ORDER BY 1.0 * SUM(late) / COUNT(*) DESC
LIMIT 10;


-- 6. The three months with the highest late rates, added together
-- Compare these with the totals in query 1.

SELECT
    COUNT(*) AS orders,
    SUM(late) AS late_orders
FROM late_orders
WHERE purchase_month IN ('2017-11', '2018-02', '2018-03');
