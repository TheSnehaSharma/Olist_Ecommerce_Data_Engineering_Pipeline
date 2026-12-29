SELECT DISTINCT
    CONCAT(order_id, '_', CAST(payment_sequential AS STRING)) AS payment_id,
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value,
    CURRENT_TIMESTAMP() AS processed_at
FROM {{ ref('obt') }}