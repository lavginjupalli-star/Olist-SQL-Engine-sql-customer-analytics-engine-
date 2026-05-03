-- Create Views
DROP VIEW IF EXISTS vw_monthly_revenue;
CREATE VIEW vw_monthly_revenue AS
SELECT * FROM (
SELECT strftime('%Y-%m', order_purchase_timestamp) month,
SUM(payment_value) revenue
FROM orders o
JOIN order_payments p USING(order_id)
GROUP BY month
);
