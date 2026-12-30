-- Query 2: Monthly delivered revenue and unique buyers (via customers JOIN)
SELECT
    SUBSTR(o.order_purchase_timestamp, 1, 7) AS month,
    COUNT(DISTINCT o.order_id) AS orders_count,
    COUNT(DISTINCT c.customer_unique_id) AS unique_buyers,
    ROUND(SUM(p.payment_value), 2) AS revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_payments p ON o.order_id = p.order_id
WHERE o.order_status = 'delivered'
GROUP BY month
ORDER BY month;