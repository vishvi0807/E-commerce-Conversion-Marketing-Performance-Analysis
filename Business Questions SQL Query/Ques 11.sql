-- 11. Which products generate the highest revenue and sell the most units, and which products contribute the most to the website's overall sales?


SELECT
    items.item_name AS product_name,
    SUM(items.quantity) AS units_sold,
    ROUND(SUM(items.item_revenue_in_usd), 2)
        AS product_revenue
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`,
    UNNEST(items) AS items
WHERE
    event_name = 'purchase'
GROUP BY
    product_name
ORDER BY
    product_revenue DESC
LIMIT 20;
