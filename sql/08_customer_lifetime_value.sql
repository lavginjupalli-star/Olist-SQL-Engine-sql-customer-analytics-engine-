-- Customer LTV
SELECT customer_id,
SUM(payment_value) total_value,
ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_purchase_timestamp) seq
FROM orders o
JOIN order_payments p USING(order_id);
