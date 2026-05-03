-- Cohort analysis
SELECT customer_id,
strftime('%Y-%m', order_purchase_timestamp) cohort
FROM orders;
