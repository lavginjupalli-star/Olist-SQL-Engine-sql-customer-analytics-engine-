-- Data Quality Checks
SELECT COUNT(*) FROM orders;

SELECT order_status, COUNT(*) cnt,
ROUND(COUNT(*)*100.0/SUM(COUNT(*)) OVER(),2) pct
FROM orders
GROUP BY order_status;
