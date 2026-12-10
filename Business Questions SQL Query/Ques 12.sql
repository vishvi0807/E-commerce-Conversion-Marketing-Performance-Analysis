-- 12. How do the number of purchase events and total revenue change over time on a daily basis?**


SELECT
    event_date,
    COUNT(*) AS purchase_events,
    ROUND(SUM(ecommerce.purchase_revenue_in_usd), 2)
        AS daily_revenue
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
WHERE
    event_name = 'purchase'
GROUP BY
    event_date
ORDER BY
    event_date;
