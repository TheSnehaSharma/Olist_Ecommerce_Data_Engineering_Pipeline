SELECT *
FROM {{ ref('silver_products') }}
WHERE product_id IS NULL
   OR product_weight_g < 0
   OR product_length_cm < 0
   OR product_height_cm < 0
   OR product_width_cm < 0
   OR (
       SELECT COUNT(product_id) - COUNT(DISTINCT product_id)
       FROM {{ ref('silver_products') }}
   ) > 0