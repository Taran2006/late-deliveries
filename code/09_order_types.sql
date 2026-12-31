-- Make order_types: one row per order and product type.


-- 1. Count the rows after each join

SELECT COUNT(*), COUNT(DISTINCT late_orders.order_id)
FROM late_orders;

SELECT COUNT(*), COUNT(DISTINCT late_orders.order_id)
FROM late_orders
INNER JOIN items ON late_orders.order_id = items.order_id;

SELECT COUNT(*), COUNT(DISTINCT late_orders.order_id)
FROM late_orders
INNER JOIN items ON late_orders.order_id = items.order_id
INNER JOIN products ON items.product_id = products.product_id;

SELECT COUNT(*), COUNT(DISTINCT late_orders.order_id)
FROM late_orders
INNER JOIN items ON late_orders.order_id = items.order_id
INNER JOIN products ON items.product_id = products.product_id
LEFT JOIN categories ON products.product_category_name = categories.product_category_name;


-- 2. Make the table
-- An order with three items of the same type gets one row.

DROP TABLE IF EXISTS order_types;

CREATE TABLE order_types AS
SELECT DISTINCT
    late_orders.order_id,
    CASE
        WHEN products.product_category_name IS NULL THEN 'unknown'
        WHEN product_category_name_english IS NULL THEN products.product_category_name
        ELSE product_category_name_english
    END AS product_type
FROM late_orders
INNER JOIN items ON late_orders.order_id = items.order_id
INNER JOIN products ON items.product_id = products.product_id
LEFT JOIN categories ON products.product_category_name = categories.product_category_name;


-- 3. Count its rows, orders and product types

SELECT COUNT(*), COUNT(DISTINCT order_id), COUNT(DISTINCT product_type)
FROM order_types;
