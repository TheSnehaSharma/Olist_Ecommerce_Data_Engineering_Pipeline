{{
    config(
        materialized='incremental',
        unique_key='customer_id'
    )
}}

SELECT
    TRIM(CAST(customer_id AS STRING)) AS customer_id,

    TRIM(CAST(customer_unique_id AS STRING)) AS customer_unique_id,

    CAST(customer_zip_code_prefix AS INT) AS customer_zip_code_prefix,

    {{ clean_text('customer_city') }} AS customer_city,

    UPPER(TRIM(customer_state)) AS customer_state,

    CAST(updated_at AS TIMESTAMP) AS updated_at,

    CURRENT_TIMESTAMP() AS processed_at

FROM {{ source('Olist_E-commerce_Databricks', 'customers') }}

{{ incremental_filter() }}