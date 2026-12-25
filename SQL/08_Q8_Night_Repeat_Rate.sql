USE Zippto_Night_Owl;
GO

WITH customer_orders AS
(
    SELECT
        customer_id,
        COUNT(*) AS night_orders
    FROM dbo.delivered_orders
    WHERE since_launch = 'True'
      AND time_band = 'Night'
    GROUP BY customer_id
)
SELECT
    COUNT(*) AS total_night_customers,

    SUM(
        CASE
            WHEN night_orders >= 2 THEN 1
            ELSE 0
        END
    ) AS repeat_night_customers,

    CAST(
        100.0 * SUM(
            CASE
                WHEN night_orders >= 2 THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS night_repeat_rate_percentage

FROM customer_orders;