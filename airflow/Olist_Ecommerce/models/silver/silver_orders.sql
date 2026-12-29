{{
    config(
        materialized='incremental',
        unique_key='order_id'
    )
}}

SELECT
    TRIM(CAST(order_id AS STRING)) AS order_id,

    TRIM(CAST(customer_id AS STRING)) AS customer_id,

    INITCAP(TRIM(order_status)) AS order_status,

    CAST(order_purchase_timestamp AS TIMESTAMP) AS order_purchase_timestamp,

    CAST(order_approved_at AS TIMESTAMP) AS order_approved_at,

    CAST(order_delivered_carrier_date AS TIMESTAMP) AS order_delivered_carrier_date,

    CAST(order_delivered_customer_date AS TIMESTAMP) AS order_delivered_customer_date,

    CAST(order_estimated_delivery_date AS TIMESTAMP) AS order_estimated_delivery_date,

    CAST(updated_at AS TIMESTAMP) AS updated_at,

    CURRENT_TIMESTAMP() AS processed_at

FROM {{ source('Olist_E-commerce_Databricks', 'orders') }}

{{ incremental_filter() }}