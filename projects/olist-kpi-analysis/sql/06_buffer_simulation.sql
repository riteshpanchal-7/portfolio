-- What if we had added extra days to the promised delivery date during the dip?
-- For each buffer (0-7 days), recompute the share of dip-period orders that would arrive late.
WITH dip AS (
    SELECT * FROM delivered WHERE month IN ('2018-02', '2018-03')
),
buffers AS (SELECT range AS buffer_days FROM range(0, 8))
SELECT
    b.buffer_days,
    ROUND(AVG((d.order_delivered_customer_date >
               d.order_estimated_delivery_date + b.buffer_days * INTERVAL 1 DAY)::INT) * 100, 1) AS late_pct
FROM buffers b CROSS JOIN dip d
GROUP BY b.buffer_days
ORDER BY b.buffer_days;
