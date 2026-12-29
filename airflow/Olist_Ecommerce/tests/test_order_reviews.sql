SELECT *
FROM {{ ref('silver_order_reviews') }} r
WHERE review_id IS NULL
   OR order_id IS NULL
   OR review_score IS NULL
   OR review_score NOT IN (1, 2, 3, 4, 5)
   OR review_answer_timestamp < review_creation_date