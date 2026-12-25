USE Zippto_Night_Owl;
GO

WITH night_orders AS
(
    SELECT
        d.city,
        d.hour,
        d.gmv,
        d.discount,
        d.delivery_fee,
        c.rider_cost_per_order
    FROM dbo.delivered_orders AS d
    INNER JOIN dbo.cost_rider_by_hour_cleaned AS c
        ON d.hour = c.hour
    WHERE d.since_launch = 'True'
      AND d.time_band = 'Night'
),
city_metrics AS
(
    SELECT
        city,
        COUNT(*) AS total_orders,

        SUM(
            (gmv - discount) * 0.22 + delivery_fee
        ) AS net_revenue,

        SUM(rider_cost_per_order) AS rider_cost,

        COUNT(*) * 7.0 AS packaging_cost

    FROM night_orders
    GROUP BY city
),
date_range AS
(
    SELECT
        DATEDIFF(
            DAY,
            MIN(CAST(created_at_ist AS DATE)),
            MAX(CAST(created_at_ist AS DATE))
        ) + 1 AS total_nights
    FROM dbo.delivered_orders
    WHERE since_launch = 'True'
),
city_store_cost AS
(
    SELECT
        city,
        COUNT(*) * 2300.0 AS daily_store_cost
    FROM dbo.stores_cleaned
    WHERE night_enabled = 1
    GROUP BY city
)
SELECT
    m.city,
    m.total_orders,
    m.net_revenue,
    m.rider_cost,
    m.packaging_cost,

    COALESCE(s.daily_store_cost, 0)
        * dr.total_nights AS store_cost,

    m.net_revenue
        - m.rider_cost
        - m.packaging_cost
        - COALESCE(s.daily_store_cost, 0)
          * dr.total_nights AS contribution_margin,

    (
        m.net_revenue
        - m.rider_cost
        - m.packaging_cost
        - COALESCE(s.daily_store_cost, 0)
          * dr.total_nights
    ) / NULLIF(m.total_orders, 0) AS contribution_margin_per_order

FROM city_metrics AS m
LEFT JOIN city_store_cost AS s
    ON m.city = s.city
CROSS JOIN date_range AS dr
ORDER BY contribution_margin_per_order ASC;