-- How much does a late delivery hurt the review?
SELECT
    CASE WHEN d.is_late = 1 THEN 'Late' ELSE 'On time' END AS delivery,
    COUNT(*)                                        AS orders,
    ROUND(AVG(r.review_score), 2)                   AS avg_review,
    ROUND(AVG((r.review_score <= 2)::INT) * 100, 1) AS negative_review_pct,
    ROUND(AVG((r.review_score = 5)::INT) * 100, 1)  AS five_star_pct
FROM delivered d
JOIN order_review r USING (order_id)
WHERE d.month BETWEEN '2017-01' AND '2018-08'
GROUP BY 1
ORDER BY 1;
