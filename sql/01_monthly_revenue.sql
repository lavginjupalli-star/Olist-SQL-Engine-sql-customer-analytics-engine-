
WITH base AS (
SELECT strftime('%Y-%m', order_purchase_timestamp) month,
SUM(payment_value) revenue,
COUNT(order_id) orders
FROM orders o
JOIN order_payments p USING(order_id)
GROUP BY month
)
SELECT *,
LAG(revenue) OVER(ORDER BY month) prev_month,
(revenue - LAG(revenue) OVER(ORDER BY month)) * 1.0 /
LAG(revenue) OVER(ORDER BY month) growth
FROM base;
