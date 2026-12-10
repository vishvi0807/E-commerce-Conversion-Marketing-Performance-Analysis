-- 2. Which marketing sources and mediums generate the highest number of unique users and website events, and which traffic sources attract the most visitors?


SELECT
    traffic_source.source AS source,
    traffic_source.medium AS medium,
    COUNT(*) AS total_events,
    COUNT(DISTINCT user_pseudo_id) AS unique_users
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
GROUP BY
    source,
    medium
ORDER BY
    unique_users DESC
LIMIT 20;