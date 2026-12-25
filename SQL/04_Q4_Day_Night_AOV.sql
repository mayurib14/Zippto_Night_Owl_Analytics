USE Zippto_Night_Owl;
GO

SELECT
    time_band,
    COUNT(*) AS total_orders,
    SUM(gmv) AS total_gmv,
    AVG(gmv) AS average_order_value
FROM dbo.delivered_orders
WHERE since_launch = 'True'
GROUP BY time_band;