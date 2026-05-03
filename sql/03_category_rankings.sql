-- Category Ranking
SELECT p.product_category_name,
SUM(oi.price) revenue,
RANK() OVER(ORDER BY SUM(oi.price) DESC) rnk
FROM order_items oi
JOIN products p USING(product_id)
GROUP BY p.product_category_name
LIMIT 20;
