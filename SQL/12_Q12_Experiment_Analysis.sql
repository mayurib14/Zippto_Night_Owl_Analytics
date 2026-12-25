USE Zippto_Night_Owl;
GO

WITH customer_night_orders AS
(
    SELECT
        e.customer_id,
        e.experiment_group,
        COUNT(d.order_id) AS night_orders
    FROM dbo.experiment_assignment_cleaned e
    LEFT JOIN dbo.delivered_orders d
        ON e.customer_id = d.customer_id
        AND d.since_launch = 'True'
        AND d.time_band = 'Night'
        AND TRY_CONVERT(DATETIME2, d.created_at_ist) >= e.assigned_at
    GROUP BY
        e.customer_id,
        e.experiment_group
)
SELECT
    experiment_group,
    COUNT(*) AS assigned_customers,
    SUM(CASE WHEN night_orders > 0 THEN 1 ELSE 0 END)
        AS night_buying_customers,
    SUM(night_orders) AS total_night_orders,
    CAST(
        100.0 * SUM(CASE WHEN night_orders > 0 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS night_conversion_rate,
    CAST(
        1.0 * SUM(night_orders) / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,3)
    ) AS night_orders_per_assigned_customer
FROM customer_night_orders
GROUP BY experiment_group
ORDER BY experiment_group;