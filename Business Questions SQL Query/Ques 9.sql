-- 9. Which device category (desktop, mobile, or tablet) generates the most sessions and purchases, and which has the highest session purchase rate?


WITH session_data AS (

    SELECT
        user_pseudo_id,

        (
            SELECT value.int_value
            FROM UNNEST(event_params)
            WHERE key = 'ga_session_id'
        ) AS ga_session_id,

        device.category AS device_category,

        MAX(IF(event_name = 'purchase', 1, 0))
            AS purchased

    FROM
        `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

    GROUP BY
        user_pseudo_id,
        ga_session_id,
        device_category

)

SELECT
    device_category,

    COUNT(*) AS total_sessions,

    COUNTIF(purchased = 1) AS purchase_sessions,

    ROUND(
        SAFE_DIVIDE(
            COUNTIF(purchased = 1),
            COUNT(*)
        ) * 100,
        2
    ) AS session_purchase_rate

FROM session_data

WHERE ga_session_id IS NOT NULL

GROUP BY device_category

ORDER BY session_purchase_rate DESC;
