
SELECT customer_state,
AVG(julianday(order_delivered_customer_date) - julianday(order_purchase_timestamp)) avg_days
FROM orders
JOIN customers USING(customer_id)
WHERE order_delivered_customer_date IS NOT NULL
GROUP BY customer_state;
