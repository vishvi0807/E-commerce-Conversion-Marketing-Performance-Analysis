-- 1. How many total events and unique users are recorded in the GA4 dataset, and over how many distinct days was the website activity tracked?


SELECT
    COUNT(*) AS total_events,
    COUNT(DISTINCT user_pseudo_id) AS total_users,
    COUNT(DISTINCT event_date) AS total_days
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`;
