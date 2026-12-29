SELECT *
FROM {{ ref('silver_order_items') }} oi
WHERE order_id IS NULL
   OR order_item_id IS NULL
   OR product_id IS NULL
   OR seller_id IS NULL
   OR price IS NULL
   OR price < 0
   OR freight_value < 0