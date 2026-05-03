-- Monthly revenue
SELECT strftime('%Y-%m', order_purchase_timestamp) month,
SUM(payment_value) revenue
FROM orders o
JOIN order_payments p USING(order_id)
GROUP BY month;
