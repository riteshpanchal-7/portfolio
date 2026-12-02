-- Headline KPIs for delivered orders, Jan 2017 to Aug 2018 (the months with full data).
SELECT
    COUNT(*)                                   AS delivered_orders,
    ROUND(SUM(v.order_value), 0)               AS revenue_brl,
    ROUND(AVG(v.order_value), 2)               AS avg_order_value_brl,
    ROUND(AVG(d.is_late) * 100, 1)             AS late_delivery_pct,
    ROUND(AVG(r.review_score), 2)              AS avg_review_score
FROM delivered d
LEFT JOIN order_value  v USING (order_id)
LEFT JOIN order_review r USING (order_id)
WHERE d.month BETWEEN '2017-01' AND '2018-08';
