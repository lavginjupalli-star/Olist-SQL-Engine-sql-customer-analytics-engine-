-- Summary Table
DROP TABLE IF EXISTS analytics_summary;

CREATE TABLE analytics_summary AS
SELECT SUM(payment_value) total_revenue
FROM order_payments;
