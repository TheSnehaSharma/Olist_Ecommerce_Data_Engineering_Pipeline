{{
    config(
        materialized='incremental',
        unique_key='product_id',
    )
}}

SELECT
    TRIM(CAST(product_id AS STRING)) AS product_id,
    
    TRIM(CAST(product_category_name AS STRING)) AS product_category_name,

    CAST(product_name_lenght AS INT) AS product_name_length,

    CAST(product_description_lenght AS INT) AS product_description_length,

    CAST(product_photos_qty AS INT) AS product_photos_qty,

    CAST(product_weight_g AS DECIMAL(12,2)) AS product_weight_g,

    CAST(product_length_cm AS DECIMAL(12,2)) AS product_length_cm,

    CAST(product_height_cm AS DECIMAL(12,2)) AS product_height_cm,

    CAST(product_width_cm AS DECIMAL(12,2)) AS product_width_cm,

    CAST(updated_at AS TIMESTAMP) AS updated_at,

    CURRENT_TIMESTAMP() AS processed_at

FROM {{ source('Olist_E-commerce_Databricks', 'products') }}

{{ incremental_filter() }}