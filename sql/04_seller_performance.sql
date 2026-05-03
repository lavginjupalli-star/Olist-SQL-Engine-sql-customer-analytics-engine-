-- Seller Performance
SELECT seller_id,
COUNT(*) orders,
AVG(price) avg_price,
RANK() OVER(ORDER BY COUNT(*) DESC) rnk
FROM order_items
GROUP BY seller_id
LIMIT 50;
