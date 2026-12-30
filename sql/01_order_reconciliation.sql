-- Query 1: Reconcile order totals (items + freight) vs actual payments
WITH items_by_order AS (
    SELECT
        order_id,
        ROUND(SUM(price), 2) AS items_total,
        ROUND(SUM(freight_value), 2) AS freight_total,
        ROUND(SUM(price + freight_value), 2) AS expected_total
    FROM order_items
    GROUP BY order_id
),
payments_by_order AS (
    SELECT
        order_id,
        ROUND(SUM(payment_value), 2) AS payment_total
    FROM order_payments
    GROUP BY order_id
)
SELECT
    o.order_status,
    COUNT(*) AS orders_count,
    ROUND(SUM(COALESCE(i.expected_total, 0)), 2) AS expected_total,
    ROUND(SUM(COALESCE(p.payment_total, 0)), 2) AS payment_total,
    ROUND(SUM(COALESCE(p.payment_total, 0) - COALESCE(i.expected_total, 0)), 2) AS diff_amount
FROM orders o
LEFT JOIN items_by_order i ON o.order_id = i.order_id
LEFT JOIN payments_by_order p ON o.order_id = p.order_id
GROUP BY o.order_status
ORDER BY orders_count DESC;