-- 5. What is the overall e-commerce performance in terms of product views, add-to-cart events, checkout events, completed purchases, and total purchase revenue?

SELECT
    COUNTIF(event_name = 'purchase') AS purchase_events,
    COUNTIF(event_name = 'view_item') AS product_views,
    COUNTIF(event_name = 'add_to_cart') AS cart_events,
    COUNTIF(event_name = 'begin_checkout') AS checkout_events,
    SUM(
        CASE
            WHEN event_name = 'purchase'
            THEN ecommerce.purchase_revenue
            ELSE 0
        END
    ) AS total_purchase_revenue
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`;