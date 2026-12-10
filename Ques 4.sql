-- 4. What does the raw GA4 event data look like, and how do user activity, device categories, traffic sources, traffic mediums, and purchase revenue appear across individual events?

SELECT
    event_date,
    event_name,
    user_pseudo_id,
    device.category AS device_category,
    traffic_source.source AS traffic_source,
    traffic_source.medium AS traffic_medium,
    ecommerce.purchase_revenue
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20201101`
LIMIT 20;