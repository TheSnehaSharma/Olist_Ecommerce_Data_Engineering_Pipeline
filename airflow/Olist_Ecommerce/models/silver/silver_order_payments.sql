{{
    config(
        materialized='incremental',
        unique_key=['order_id', 'payment_sequential']
    )
}}

SELECT
    TRIM(CAST(order_id AS STRING)) AS order_id,

    CAST(payment_sequential AS INT) AS payment_sequential,

    LOWER(TRIM(payment_type)) AS payment_type,

    CAST(payment_installments AS INT) AS payment_installments,

    CAST(payment_value AS DECIMAL(12,2)) AS payment_value,

    CAST(updated_at AS TIMESTAMP) AS updated_at,

    CURRENT_TIMESTAMP() AS processed_at

FROM {{ source('Olist_E-commerce_Databricks', 'order_payments') }}

{{ incremental_filter() }}