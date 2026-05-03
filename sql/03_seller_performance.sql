
SELECT seller_id,
COUNT(*) orders,
SUM(price) revenue,
NTILE(4) OVER(ORDER BY SUM(price) DESC) quartile
FROM order_items
GROUP BY seller_id;
