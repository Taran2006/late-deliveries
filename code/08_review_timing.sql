-- Were late orders reviewed before or after they arrived?

-- Rank each order's reviews, so the newest one is number 1.
WITH ranked_reviews AS (
    SELECT
        order_id,
        review_answer_timestamp,
        RANK() OVER (
            PARTITION BY order_id
            ORDER BY review_answer_timestamp DESC
        ) AS review_rank
    FROM reviews
)

SELECT
    late,
    CASE
        WHEN review_answer_timestamp < order_delivered_customer_date THEN 'before'
        ELSE 'after'
    END AS reviewed,
    COUNT(*),
    AVG(review_score)
FROM late_orders
INNER JOIN orders
    ON late_orders.order_id = orders.order_id
INNER JOIN ranked_reviews
    ON late_orders.order_id = ranked_reviews.order_id
    AND review_rank = 1
GROUP BY late, reviewed;
