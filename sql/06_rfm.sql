-- RFM basic model
SELECT customer_id,
COUNT(order_id) freq,
SUM(payment_value) monetary
FROM orders o
JOIN order_payments p USING(order_id)
GROUP BY customer_id;
