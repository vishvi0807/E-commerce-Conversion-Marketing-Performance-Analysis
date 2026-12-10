-- 7. How many unique sessions reach each stage of the e-commerce shopping journey (product view, add to cart, begin checkout, and purchase), and where does the biggest drop-off occur?


WITH event_data AS (

    SELECT
        user_pseudo_id,

        (
            SELECT value.int_value
            FROM UNNEST(event_params)
            WHERE key = 'ga_session_id'
        ) AS ga_session_id,

        event_name

    FROM
        `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

),

session_data AS (

    SELECT
        CONCAT(
            user_pseudo_id,
            '-',
            CAST(ga_session_id AS STRING)
        ) AS session_key,

        MAX(IF(event_name = 'view_item', 1, 0))
            AS viewed_product,

        MAX(IF(event_name = 'add_to_cart', 1, 0))
            AS added_to_cart,

        MAX(IF(event_name = 'begin_checkout', 1, 0))
            AS began_checkout,

        MAX(IF(event_name = 'purchase', 1, 0))
            AS purchased

    FROM event_data

    WHERE
        user_pseudo_id IS NOT NULL
        AND ga_session_id IS NOT NULL

    GROUP BY session_key

)

SELECT
    COUNTIF(viewed_product = 1) AS product_view_sessions,

    COUNTIF(added_to_cart = 1) AS cart_sessions,

    COUNTIF(began_checkout = 1) AS checkout_sessions,

    COUNTIF(purchased = 1) AS purchase_sessions

FROM session_data;
