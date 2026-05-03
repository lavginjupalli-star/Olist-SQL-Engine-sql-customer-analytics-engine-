
SELECT payment_type,
SUM(payment_value) total
FROM order_payments
GROUP BY payment_type;
