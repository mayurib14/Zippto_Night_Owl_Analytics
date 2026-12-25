USE Zippto_Night_Owl;
GO

SELECT
    COUNT(*) AS total_orders,

    SUM(
        CASE
            WHEN time_band = 'Night' THEN 1
            ELSE 0
        END
    ) AS night_orders,

    CAST(
        100.0 * SUM(
            CASE
                WHEN time_band = 'Night' THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS night_order_share_percentage

FROM dbo.delivered_orders
WHERE since_launch = 'True';