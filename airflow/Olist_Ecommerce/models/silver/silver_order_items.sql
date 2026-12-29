{{
    config(
        materialized='incremental',
        unique_key=['order_id', 'order_item_id']
    )
}}

SELECT
    TRIM(CAST(order_id AS STRING)) AS order_id,

    CAST(order_item_id AS INT) AS order_item_id,

    TRIM(CAST(product_id AS STRING)) AS product_id,

    TRIM(CAST(seller_id AS STRING)) AS seller_id,

    CAST(shipping_limit_date AS TIMESTAMP) AS shipping_limit_date,

    CAST(price AS DECIMAL(12,2)) AS price,

    CAST(freight_value AS DECIMAL(12,2)) AS freight_value,

    CAST(updated_at AS TIMESTAMP) AS updated_at,

    CURRENT_TIMESTAMP() AS processed_at

FROM {{ source('Olist_E-commerce_Databricks', 'order_items') }}

{{ incremental_filter() }}