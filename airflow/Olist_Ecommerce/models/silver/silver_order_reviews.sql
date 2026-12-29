{{
    config(
        materialized='incremental',
        unique_key='review_id'
    )
}}

SELECT
    TRIM(CAST(review_id AS STRING)) AS review_id,

    TRIM(CAST(order_id AS STRING)) AS order_id,

    CAST(review_score AS INT) AS review_score,

    LOWER(TRIM(CAST(review_comment_title AS STRING))) AS review_comment_title,

    LOWER(TRIM(CAST(review_comment_message AS STRING))) AS review_comment_message,

    CAST(review_creation_date AS TIMESTAMP) AS review_creation_date,

    CAST(review_answer_timestamp AS TIMESTAMP) AS review_answer_timestamp,

    CAST(updated_at AS TIMESTAMP) AS updated_at,

    CURRENT_TIMESTAMP() AS processed_at

FROM {{ source('Olist_E-commerce_Databricks', 'order_reviews') }}

{{ incremental_filter() }}