-- RFM Segmentation
WITH base AS (
SELECT customer_unique_id,
COUNT(order_id) freq,
SUM(payment_value) monetary
FROM orders o
JOIN customers c USING(customer_id)
JOIN order_payments p USING(order_id)
GROUP BY customer_unique_id
)
SELECT *,
NTILE(5) OVER(ORDER BY monetary DESC) m_score
FROM base;
