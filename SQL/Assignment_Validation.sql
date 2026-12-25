USE Zippto_Night_Owl;
GO

SELECT
    COUNT(*) AS night_orders_before_assignment
FROM dbo.experiment_assignment_cleaned e
INNER JOIN dbo.delivered_orders d
    ON e.customer_id = d.customer_id
WHERE d.since_launch = 'True'
  AND d.time_band = 'Night'
  AND TRY_CONVERT(DATETIME2, d.created_at_ist) < e.assigned_at;