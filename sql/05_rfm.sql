
WITH base AS (
SELECT c.customer_unique_id,
COUNT(o.order_id) freq,
SUM(p.payment_value) monetary,
MAX(o.order_purchase_timestamp) last_purchase
FROM orders o
JOIN customers c USING(customer_id)
JOIN order_payments p USING(order_id)
GROUP BY c.customer_unique_id
)
SELECT *,
NTILE(5) OVER(ORDER BY monetary DESC) m_score
FROM base;
