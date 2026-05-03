-- Cohort Retention
SELECT strftime('%Y-%m', order_purchase_timestamp) cohort,
COUNT(DISTINCT customer_id) customers
FROM orders
GROUP BY cohort;
