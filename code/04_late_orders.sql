-- Make late_orders: one row per delivered order, marked late or not.

DROP TABLE IF EXISTS late_orders;

CREATE TABLE late_orders AS

-- Rank each order's reviews, so the newest one is number 1.
WITH ranked_reviews AS (
    SELECT
        order_id,
        review_score,
        RANK() OVER (
            PARTITION BY order_id
            ORDER BY review_answer_timestamp DESC
        ) AS review_rank
    FROM reviews
)

SELECT
    orders.order_id,
    SUBSTR(order_purchase_timestamp, 1, 7) AS purchase_month,
    DATE(order_estimated_delivery_date) AS promised_day,
    DATE(order_delivered_customer_date) AS arrival_day,
    CASE
        WHEN DATE(order_delivered_customer_date) > DATE(order_estimated_delivery_date) THEN 1
        ELSE 0
    END AS late,
    review_score
FROM orders
LEFT JOIN ranked_reviews
    ON orders.order_id = ranked_reviews.order_id
    AND review_rank = 1
WHERE order_status = 'delivered'
    AND order_delivered_customer_date IS NOT NULL
    AND order_estimated_delivery_date IS NOT NULL;
