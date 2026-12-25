USE Zippto_Night_Owl;
GO

WITH order_costs AS
(
    SELECT
        d.time_band,
        d.gmv,
        d.discount,
        d.delivery_fee,
        c.rider_cost_per_order
    FROM dbo.delivered_orders AS d
    INNER JOIN dbo.cost_rider_by_hour_cleaned AS c
        ON d.hour = c.hour
    WHERE d.since_launch = 'True'
),
band_metrics AS
(
    SELECT
        time_band,
        COUNT(*) AS total_orders,

        SUM(
            (gmv - discount) * 0.22 + delivery_fee
        ) AS net_revenue,

        SUM(rider_cost_per_order) AS rider_cost,

        COUNT(*) * 7.0 AS packaging_cost

    FROM order_costs
    GROUP BY time_band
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
store_cost AS
(
    SELECT
        COUNT(*) * 2300.0 * dr.total_nights AS night_store_cost
    FROM dbo.stores_cleaned AS s
    CROSS JOIN date_range AS dr
    WHERE s.night_enabled = 1
    GROUP BY dr.total_nights
)
SELECT
    b.time_band,
    b.total_orders,
    b.net_revenue,
    b.rider_cost,
    b.packaging_cost,

    CASE
        WHEN b.time_band = 'Night'
        THEN COALESCE(sc.night_store_cost, 0)
        ELSE 0
    END AS store_cost,

    b.net_revenue
        - b.rider_cost
        - b.packaging_cost
        - CASE
            WHEN b.time_band = 'Night'
            THEN COALESCE(sc.night_store_cost, 0)
            ELSE 0
          END AS contribution_margin,

    (
        b.net_revenue
        - b.rider_cost
        - b.packaging_cost
        - CASE
            WHEN b.time_band = 'Night'
            THEN COALESCE(sc.night_store_cost, 0)
            ELSE 0
          END
    ) / NULLIF(b.total_orders, 0) AS contribution_margin_per_order

FROM band_metrics AS b
CROSS JOIN store_cost AS sc
ORDER BY b.time_band;