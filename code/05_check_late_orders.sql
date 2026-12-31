-- Checks on late_orders. Run one query at a time.


-- 1. Is there one row per order?

SELECT COUNT(*), COUNT(DISTINCT order_id)
FROM late_orders;


-- 2. Is that every delivered order with both dates?

SELECT COUNT(*)
FROM orders
WHERE order_status = 'delivered'
    AND order_delivered_customer_date IS NOT NULL
    AND order_estimated_delivery_date IS NOT NULL;


-- 3. How many orders came late?

SELECT SUM(late)
FROM late_orders;


-- 4. Count them a second way, straight from the orders table.

SELECT COUNT(*)
FROM orders
WHERE order_status = 'delivered'
    AND SUBSTR(order_delivered_customer_date, 1, 10) > SUBSTR(order_estimated_delivery_date, 1, 10);


-- 5. How many would look late if the time counted?

SELECT COUNT(*)
FROM orders
WHERE order_status = 'delivered'
    AND order_delivered_customer_date > order_estimated_delivery_date;


-- 6. How many orders have no review?

SELECT COUNT(*)
FROM late_orders
WHERE review_score IS NULL;


-- 7. Follow three orders from the raw tables to late_orders.

SELECT
    order_id,
    order_status,
    order_purchase_timestamp,
    order_estimated_delivery_date,
    order_delivered_customer_date
FROM orders
WHERE order_id IN (
    '0032d07457ae9c806c79368d7d9ce96b',
    '00a3f1ef430d3984dece2f39d6cbf431',
    '28fbe65f18578f91f026300af5e6bdbc'
)
ORDER BY order_id;

SELECT order_id, review_score, review_answer_timestamp
FROM reviews
WHERE order_id IN (
    '0032d07457ae9c806c79368d7d9ce96b',
    '00a3f1ef430d3984dece2f39d6cbf431',
    '28fbe65f18578f91f026300af5e6bdbc'
)
ORDER BY order_id, review_answer_timestamp;

SELECT *
FROM late_orders
WHERE order_id IN (
    '0032d07457ae9c806c79368d7d9ce96b',
    '00a3f1ef430d3984dece2f39d6cbf431',
    '28fbe65f18578f91f026300af5e6bdbc'
)
ORDER BY order_id;


-- 8. What is the average score for on-time (0) and late (1) orders?

SELECT late, COUNT(*), AVG(review_score)
FROM late_orders
GROUP BY late;
