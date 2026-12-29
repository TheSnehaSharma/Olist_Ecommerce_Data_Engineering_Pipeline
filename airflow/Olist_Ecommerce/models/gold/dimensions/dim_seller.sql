SELECT DISTINCT
    seller_id,
    seller_city,
    seller_state,
    seller_latitude,
    seller_longitude,
    seller_updated_at,
    CURRENT_TIMESTAMP() AS fprocessed_at
FROM {{ ref('obt') }}