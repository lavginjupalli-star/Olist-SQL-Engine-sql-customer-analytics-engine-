
SELECT customer_id,
SUM(payment_value) lifetime_value
FROM orders o
JOIN order_payments p USING(order_id)
GROUP BY customer_id;
