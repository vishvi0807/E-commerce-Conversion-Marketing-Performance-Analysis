-- 6. How many users visited the e-commerce website, how many key shopping activities took place, and how much total revenue did the website generate?


SELECT
    COUNT(DISTINCT user_pseudo_id) AS total_users,

    COUNTIF(event_name = 'session_start')
        AS session_start_events,

    COUNTIF(event_name = 'purchase')
        AS purchase_events,

    COUNTIF(event_name = 'view_item')
        AS product_view_events,

    COUNTIF(event_name = 'add_to_cart')
        AS add_to_cart_events,

    COUNTIF(event_name = 'begin_checkout')
        AS checkout_events,

    ROUND(
        SUM(
            CASE
                WHEN event_name = 'purchase'
                THEN ecommerce.purchase_revenue
                ELSE 0
            END
        ),
        2
    ) AS total_purchase_revenue

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`;
