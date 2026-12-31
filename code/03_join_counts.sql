-- Join one table at a time and count the rows after each join.
-- Run one query at a time. The joins can take a few seconds.


-- 1. Orders on their own

SELECT COUNT(*), COUNT(DISTINCT orders.order_id)
FROM orders;


-- 2. Add items

SELECT COUNT(*), COUNT(DISTINCT orders.order_id)
FROM orders
LEFT JOIN items ON orders.order_id = items.order_id;


-- 3. Add customers

SELECT COUNT(*), COUNT(DISTINCT orders.order_id)
FROM orders
LEFT JOIN items ON orders.order_id = items.order_id
LEFT JOIN customers ON orders.customer_id = customers.customer_id;


-- 4. Add reviews

SELECT COUNT(*), COUNT(DISTINCT orders.order_id)
FROM orders
LEFT JOIN items ON orders.order_id = items.order_id
LEFT JOIN customers ON orders.customer_id = customers.customer_id
LEFT JOIN reviews ON orders.order_id = reviews.order_id;


-- 5. Which orders have more than one item?

SELECT order_id, COUNT(*)
FROM items
GROUP BY order_id
HAVING COUNT(*) > 1
ORDER BY COUNT(*) DESC;


-- 6. Which orders have more than one review?

SELECT order_id, COUNT(*)
FROM reviews
GROUP BY order_id
HAVING COUNT(*) > 1
ORDER BY COUNT(*) DESC;


-- 7. What happens to one order with three items and two reviews?

SELECT orders.order_id, order_item_id, review_score, review_answer_timestamp
FROM orders
LEFT JOIN items ON orders.order_id = items.order_id
LEFT JOIN reviews ON orders.order_id = reviews.order_id
WHERE orders.order_id = '28fbe65f18578f91f026300af5e6bdbc';
