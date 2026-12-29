{% macro incremental_filter(timestamp_column='updated_at') %}

    {% if is_incremental() %}

        WHERE {{ timestamp_column }} >= (
            SELECT COALESCE(
                MAX({{ timestamp_column }}),
                CAST('1900-01-01' AS TIMESTAMP)
            )
            FROM {{ this }}
        )

    {% endif %}

{% endmacro %}