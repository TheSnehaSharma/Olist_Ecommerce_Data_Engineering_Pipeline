WITH order_items AS (
    SELECT DISTINCT
        order_id,
        order_item_id,
        customer_id,
        product_id,
        seller_id,
        item_price,
        freight_value,
        item_total_amount
    FROM {{ ref('obt') }}
),

payment_mapping AS (
    SELECT
        order_id,
        SORT_ARRAY(COLLECT_SET(payment_id)) AS payment_ids
    FROM {{ ref('dim_order_payment') }}
    GROUP BY order_id
),

review_mapping AS (
    SELECT
        order_id,
        SORT_ARRAY(COLLECT_SET(review_id)) AS review_ids
    FROM {{ ref('dim_order_review') }}
    GROUP BY order_id
)

SELECT

    oi.order_id,
    oi.order_item_id,
    oi.customer_id,
    oi.product_id,
    oi.seller_id,
    pm.payment_ids,
    rm.review_ids,
    oi.item_price,
    oi.freight_value,
    oi.item_total_amount,
    CURRENT_TIMESTAMP() AS processed_at

FROM order_items oi

LEFT JOIN payment_mapping pm
    ON oi.order_id = pm.order_id

LEFT JOIN review_mapping rm
    ON oi.order_id = rm.order_id