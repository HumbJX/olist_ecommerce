-- Query 3: Top 15 product categories (delivered orders, English names)
SELECT
    COALESCE(ct.product_category_name_english, p.product_category_name, 'unknown') AS category,
    COUNT(DISTINCT oi.order_id) AS orders_count,
    COUNT(*) AS items_sold,
    ROUND(SUM(oi.price), 2) AS items_revenue,
    ROUND(SUM(oi.freight_value), 2) AS freight_total,
    ROUND(AVG(oi.price), 2) AS avg_item_price
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
LEFT JOIN category_translation ct ON p.product_category_name = ct.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY category
ORDER BY items_revenue DESC
LIMIT 15;