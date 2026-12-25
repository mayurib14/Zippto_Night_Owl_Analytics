USE Zippto_Night_Owl;
GO

SELECT
    source_system,
    COUNT(*) AS total_records,

    SUM(
        CASE
            WHEN RIGHT(
                LTRIM(RTRIM(created_at)), 1
            ) = 'Z'
            THEN 1
            ELSE 0
        END
    ) AS utc_timestamp_records,

    CAST(
        100.0 * SUM(
            CASE
                WHEN RIGHT(
                    LTRIM(RTRIM(created_at)), 1
                ) = 'Z'
                THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS utc_timestamp_percentage

FROM dbo.raw_orders
GROUP BY source_system
ORDER BY source_system;