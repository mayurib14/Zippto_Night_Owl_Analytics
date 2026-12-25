USE Zippto_Night_Owl;
GO

SELECT
    time_band,
    COUNT(*) AS total_orders,

    SUM(
        CASE
            WHEN delivered_minutes <= promised_minutes THEN 1
            ELSE 0
        END
    ) AS on_time_orders,

    CAST(
        100.0 * SUM(
            CASE
                WHEN delivered_minutes <= promised_minutes THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS on_time_percentage

FROM dbo.delivered_orders
WHERE since_launch = 'True'
GROUP BY time_band;