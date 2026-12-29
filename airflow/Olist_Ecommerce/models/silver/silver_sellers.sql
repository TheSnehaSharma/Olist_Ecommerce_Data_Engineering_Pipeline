{{
    config(
        materialized='incremental',
        unique_key='seller_id',
    )
}}

SELECT
    TRIM(CAST(seller_id AS STRING)) AS seller_id,

    CAST(seller_zip_code_prefix AS INT) AS seller_zip_code_prefix,

    {{ clean_text('seller_city') }} AS seller_city,

    UPPER(TRIM(seller_state)) AS seller_state,

    CAST(updated_at AS TIMESTAMP) AS updated_at,

    CURRENT_TIMESTAMP() AS processed_at

FROM {{ source('Olist_E-commerce_Databricks', 'sellers') }}

{{ incremental_filter() }}