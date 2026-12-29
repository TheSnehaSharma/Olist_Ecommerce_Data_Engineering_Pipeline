SELECT DISTINCT
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date,
    order_updated_at,
    CURRENT_TIMESTAMP() AS processed_at
FROM {{ ref('obt') }}