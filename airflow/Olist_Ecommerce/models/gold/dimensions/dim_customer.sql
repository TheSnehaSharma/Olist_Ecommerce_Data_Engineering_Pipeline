SELECT DISTINCT
    customer_id,
    customer_unique_id,
    customer_city,
    customer_state,
    customer_latitude,
    customer_longitude,
    customer_updated_at,
    CURRENT_TIMESTAMP() AS processed_at
FROM {{ ref('obt') }}