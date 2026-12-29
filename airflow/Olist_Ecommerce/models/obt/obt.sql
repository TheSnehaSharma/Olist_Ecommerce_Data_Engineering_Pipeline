
{% set configs = [

    {
        "table": "`olist_e-commerce`.silver.silver_order_items",
        "columns": """
            oi.order_id,
            oi.order_item_id,
            oi.product_id,
            oi.seller_id,
            oi.shipping_limit_date,
            oi.price AS item_price,
            oi.freight_value,
            (oi.price + oi.freight_value) AS item_total_amount
        """,
        "alias": "oi"
    },

    {
        "table": "`olist_e-commerce`.silver.silver_orders",
        "columns": """
            o.customer_id,
            o.order_status,
            o.order_purchase_timestamp,
            o.order_approved_at,
            o.order_delivered_carrier_date,
            o.order_delivered_customer_date,
            o.order_estimated_delivery_date,
            o.updated_at AS order_updated_at
        """,
        "alias": "o",
        "join_condition": "oi.order_id = o.order_id"
    },

    {
        "table": "`olist_e-commerce`.silver.silver_customers",
        "columns": """
            c.customer_unique_id,
            c.customer_city,
            c.customer_state,
            c.updated_at AS customer_updated_at
        """,
        "alias": "c",
        "join_condition": "o.customer_id = c.customer_id"
    },

    {
    "table": "`olist_e-commerce`.bronze.geolocation",
    "columns": """
        cg.geolocation_lat AS customer_latitude,
        cg.geolocation_lng AS customer_longitude
    """,
    "alias": "cg",
    "join_condition": "c.customer_zip_code_prefix = cg.geolocation_zip_code_prefix"
    },

    {
        "table": "`olist_e-commerce`.silver.silver_products",
        "columns": """
            p.product_weight_g,
            p.product_length_cm,
            p.product_height_cm,
            p.product_width_cm,
            p.updated_at AS product_updated_at
        """,
        "alias": "p",
        "join_condition": "oi.product_id = p.product_id"
    },

    {
        "table": "`olist_e-commerce`.bronze.product_category_name_translation",
        "columns": """
            pct.product_category_name_english AS product_category
        """,
        "alias": "pct",
        "join_condition": "p.product_category_name = pct.product_category_name"
    },

    {
        "table": "`olist_e-commerce`.silver.silver_sellers",
        "columns": """
            s.seller_city,
            s.seller_state,
            s.updated_at AS seller_updated_at
        """,
        "alias": "s",
        "join_condition": "oi.seller_id = s.seller_id"
    },

    {
    "table": "`olist_e-commerce`.bronze.geolocation",
    "columns": """
        sg.geolocation_lat AS seller_latitude,
        sg.geolocation_lng AS seller_longitude
    """,
    "alias": "sg",
    "join_condition": "s.seller_zip_code_prefix = sg.geolocation_zip_code_prefix"
    },

    {
        "table": "`olist_e-commerce`.silver.silver_order_payments",
        "columns": """
            pay.payment_sequential,
            pay.payment_type,
            pay.payment_installments,
            pay.payment_value
        """,
        "alias": "pay",
        "join_condition": "oi.order_id = pay.order_id"
    },

    {
        "table": "`olist_e-commerce`.silver.silver_order_reviews",
        "columns": """
            r.review_id,
            r.review_score,
            r.review_creation_date,
            r.review_answer_timestamp
        """,
        "alias": "r",
        "join_condition": "oi.order_id = r.order_id"
    }


] %}

SELECT

    {% for config in configs %}
        {{ config['columns'] }}
        {% if not loop.last %},{% endif %}
    {% endfor %},

    CURRENT_TIMESTAMP() AS obt_processed_at

FROM

    {% for config in configs %}

        {% if loop.first %}

            {{ config['table'] }} AS {{ config['alias'] }}

        {% else %}

            LEFT JOIN
                {{ config['table'] }} AS {{ config['alias'] }}
            ON
                {{ config['join_condition'] }}

        {% endif %}

    {% endfor %}
