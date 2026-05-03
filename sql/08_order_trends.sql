
SELECT strftime('%Y-%m', order_purchase_timestamp) month,
COUNT(order_id) orders
FROM orders
GROUP BY month;
