-- 10. How many unique transactions occurred, how much total revenue did the e-commerce website generate, and what was the average order value (AOV)? 


SELECT
    COUNT(DISTINCT ecommerce.transaction_id)
        AS total_transactions,

    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS total_revenue,

    ROUND(
        SAFE_DIVIDE(
            SUM(ecommerce.purchase_revenue),
            COUNT(DISTINCT ecommerce.transaction_id)
        ),
        2
    ) AS average_order_value

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
    event_name = 'purchase'

    AND ecommerce.transaction_id IS NOT NULL;
