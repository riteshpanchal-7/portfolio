-- Late-delivery rate by customer state: baseline vs dip (top 10 states by dip-period orders).
WITH p AS (
    SELECT *,
        CASE WHEN month IN ('2018-02', '2018-03')       THEN 'dip'
             WHEN month BETWEEN '2017-09' AND '2018-01' THEN 'base'
        END AS period
    FROM delivered
)
SELECT
    state,
    COUNT(*) FILTER (WHERE period = 'dip')                            AS dip_orders,
    ROUND(AVG(is_late) FILTER (WHERE period = 'base') * 100, 1)       AS late_pct_baseline,
    ROUND(AVG(is_late) FILTER (WHERE period = 'dip')  * 100, 1)       AS late_pct_dip,
    ROUND(SUM(is_late) FILTER (WHERE period = 'dip') * 100.0
          / (SELECT SUM(is_late) FROM p WHERE period = 'dip'), 1)     AS share_of_dip_late_orders
FROM p
GROUP BY state
ORDER BY dip_orders DESC
LIMIT 10;
