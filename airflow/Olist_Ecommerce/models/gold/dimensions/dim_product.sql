SELECT DISTINCT
    product_id,
    product_category,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm,
    product_updated_at,
    CURRENT_TIMESTAMP() AS processed_at
FROM {{ ref('obt') }}
