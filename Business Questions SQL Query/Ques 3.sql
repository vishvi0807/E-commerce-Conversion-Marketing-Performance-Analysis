-- 3. Which events occur most frequently on the e-commerce website, and what does the distribution of user activities tell us about customer behaviour?



SELECT
    event_name,
    COUNT(*) AS event_count
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
GROUP BY
    event_name
ORDER BY
    event_count DESC;
