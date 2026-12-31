-- Checks on the nine tables. Run one query at a time.


-- 1. How many rows are in each table?

SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM items;
SELECT COUNT(*) FROM payments;
SELECT COUNT(*) FROM reviews;
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM sellers;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM categories;
SELECT COUNT(*) FROM locations;


-- 2. What do orders and reviews look like?

SELECT * FROM orders LIMIT 5;

SELECT * FROM reviews LIMIT 5;


-- 3. How many orders have each date?
-- COUNT with a column name skips the missing ones.

SELECT
    COUNT(*),
    COUNT(order_purchase_timestamp),
    COUNT(order_approved_at),
    COUNT(order_delivered_carrier_date),
    COUNT(order_delivered_customer_date),
    COUNT(order_estimated_delivery_date)
FROM orders;


-- 4. How many orders have no arrival date?

SELECT COUNT(*)
FROM orders
WHERE order_delivered_customer_date IS NULL;


-- 5. Are any missing dates saved as empty text?

SELECT COUNT(*)
FROM orders
WHERE order_purchase_timestamp = ''
    OR order_approved_at = ''
    OR order_delivered_carrier_date = ''
    OR order_delivered_customer_date = ''
    OR order_estimated_delivery_date = '';


-- 6. Does each order show up once in the table?

SELECT COUNT(*), COUNT(DISTINCT order_id) FROM orders;

SELECT COUNT(*), COUNT(DISTINCT order_id) FROM items;

SELECT COUNT(*), COUNT(DISTINCT order_id) FROM reviews;


-- 7. When was the first order, and the last one?

SELECT order_purchase_timestamp
FROM orders
ORDER BY order_purchase_timestamp
LIMIT 1;

SELECT order_purchase_timestamp
FROM orders
ORDER BY order_purchase_timestamp DESC
LIMIT 1;


-- 8. Did anything arrive before it was bought?

SELECT COUNT(*)
FROM orders
WHERE order_delivered_customer_date < order_purchase_timestamp;


-- 9. Which orders are marked delivered but have no arrival date?

SELECT order_id, order_purchase_timestamp, order_estimated_delivery_date
FROM orders
WHERE order_status = 'delivered'
    AND order_delivered_customer_date IS NULL;
