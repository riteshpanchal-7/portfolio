-- Top 10 product categories by revenue, with their late rate and review score.
SELECT
    COALESCE(e.product_category_name_english, p.product_category_name, 'unknown') AS category,
    COUNT(DISTINCT i.order_id)              AS orders,
    ROUND(SUM(i.price + i.freight_value),0) AS revenue_brl,
    ROUND(AVG(d.is_late) * 100, 1)          AS late_pct,
    ROUND(AVG(r.review_score), 2)           AS avg_review
FROM items i
JOIN delivered d USING (order_id)
LEFT JOIN products p USING (product_id)
LEFT JOIN category_en e USING (product_category_name)
LEFT JOIN order_review r USING (order_id)
WHERE d.month BETWEEN '2017-01' AND '2018-08'
GROUP BY 1
ORDER BY revenue_brl DESC
LIMIT 10;
