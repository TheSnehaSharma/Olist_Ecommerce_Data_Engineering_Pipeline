SELECT DISTINCT
    review_id,
    order_id,
    review_score,
    review_creation_date,
    review_answer_timestamp,
    CURRENT_TIMESTAMP() AS processed_at
FROM {{ ref('obt') }}