USE Zippto_Night_Owl;
GO

SELECT
    COUNT(*) AS total_raw_rows,

    SUM(
        CASE
            WHEN is_test = 'True' THEN 1
            ELSE 0
        END
    ) AS test_orders,

    SUM(
        CASE
            WHEN is_test = 'False' THEN 1
            ELSE 0
        END
    ) AS non_test_rows,

    COUNT(
        DISTINCT CASE
            WHEN is_test = 'False' THEN order_id
        END
    ) AS unique_non_test_orders,

    SUM(
        CASE
            WHEN is_test = 'False' THEN 1
            ELSE 0
        END
    )
    -
    COUNT(
        DISTINCT CASE
            WHEN is_test = 'False' THEN order_id
        END
    ) AS duplicate_rows_removed

FROM dbo.raw_orders;