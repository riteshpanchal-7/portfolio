-- Monthly orders, revenue, late-delivery rate and review score.
SELECT
    d.month,
    COUNT(*)                               AS orders,
    ROUND(SUM(v.order_value), 0)           AS revenue_brl,
    ROUND(AVG(d.is_late) * 100, 1)         AS late_pct,
    ROUND(AVG(r.review_score), 2)          AS avg_review,
    ROUND(AVG((r.review_score <= 2)::INT) * 100, 1) AS negative_review_pct
FROM delivered d
LEFT JOIN order_value  v USING (order_id)
LEFT JOIN order_review r USING (order_id)
WHERE d.month BETWEEN '2017-01' AND '2018-08'
GROUP BY d.month
ORDER BY d.month;
