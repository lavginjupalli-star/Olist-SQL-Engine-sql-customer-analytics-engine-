-- Delivery Performance
SELECT customer_state,
AVG(julianday(order_delivered_customer_date)-julianday(order_purchase_timestamp)) avg_days
FROM orders o
JOIN customers c USING(customer_id)
GROUP BY customer_state;
