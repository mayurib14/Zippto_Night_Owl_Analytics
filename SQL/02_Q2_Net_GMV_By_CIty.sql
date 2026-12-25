SELECT DISTINCT since_launch
FROM dbo.delivered_orders;

SELECT
    city,
    COUNT(*) AS total_orders,
    SUM(gmv - discount) AS net_gmv
FROM dbo.delivered_orders
WHERE since_launch = 'True'
GROUP BY city
ORDER BY net_gmv DESC;
