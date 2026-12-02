-- Which part of the delivery got slower in the Feb-Mar 2018 dip?
-- Baseline = Sep 2017 to Jan 2018 (the 5 months before the dip).
WITH p AS (
    SELECT *,
        CASE WHEN month IN ('2018-02', '2018-03')       THEN '2. Dip (Feb-Mar 2018)'
             WHEN month BETWEEN '2017-09' AND '2018-01' THEN '1. Baseline (Sep 2017-Jan 2018)'
        END AS period
    FROM delivered
)
SELECT
    period,
    COUNT(*)                         AS orders,
    ROUND(AVG(is_late) * 100, 1)     AS late_pct,
    ROUND(AVG(seller_days), 1)       AS seller_handling_days,
    ROUND(AVG(carrier_days), 1)      AS carrier_transit_days,
    ROUND(AVG(total_days), 1)        AS total_delivery_days,
    ROUND(AVG(promised_days), 1)     AS promised_days
FROM p
WHERE period IS NOT NULL
GROUP BY period
ORDER BY period;
