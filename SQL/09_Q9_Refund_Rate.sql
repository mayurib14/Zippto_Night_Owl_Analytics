USE Zippto_Night_Owl;
GO

WITH order_counts AS
(
    SELECT
        time_band,
        COUNT(*) AS total_orders
    FROM dbo.orders_deduplicated
    WHERE since_launch = 'True'
    GROUP BY time_band
),
refund_counts AS
(
    SELECT
        time_band,
        COUNT(DISTINCT parent_order_id) AS refunded_orders
    FROM dbo.refunds_cleaned
    WHERE since_launch = 'True'
    GROUP BY time_band
)
SELECT
    o.time_band,
    o.total_orders,
    COALESCE(r.refunded_orders, 0) AS refunded_orders,

    CAST(
        100.0 * COALESCE(r.refunded_orders, 0)
        / NULLIF(o.total_orders, 0)
        AS DECIMAL(10,2)
    ) AS refund_rate_percentage

FROM order_counts AS o
LEFT JOIN refund_counts AS r
    ON o.time_band = r.time_band
ORDER BY o.time_band;