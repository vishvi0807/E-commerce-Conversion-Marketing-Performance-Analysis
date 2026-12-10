-- 8. Which marketing sources and mediums bring the most website sessions, how many of those sessions result in purchases, and which sources have the highest session purchase rate?


WITH session_data AS (

    SELECT
        user_pseudo_id,

        (
            SELECT value.int_value
            FROM UNNEST(event_params)
            WHERE key = 'ga_session_id'
        ) AS ga_session_id,

        traffic_source.source AS source,
        traffic_source.medium AS medium,

        MAX(IF(event_name = 'purchase', 1, 0))
            AS purchased

    FROM
        `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

    GROUP BY
        user_pseudo_id,
        ga_session_id,
        source,
        medium

)

SELECT
    source,
    medium,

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

GROUP BY
    source,
    medium

ORDER BY
    total_sessions DESC

LIMIT 20;
