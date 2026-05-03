
SELECT
COUNT(*) total_orders,
SUM(payment_value) revenue
FROM order_payments;
