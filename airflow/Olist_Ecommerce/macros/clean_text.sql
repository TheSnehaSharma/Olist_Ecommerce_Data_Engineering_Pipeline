{% macro clean_text(column_name) %}

    INITCAP(
        REGEXP_REPLACE(
            TRANSLATE(
                LOWER(TRIM(CAST({{ column_name }} AS STRING))),
                'áàâãäéèêëíìîïóòôõöúùûüçñ',
                'aaaaaeeeeiiiiooooouuuucn'
            ),
            '\\s+',
            ' '
        )
    )

{% endmacro %}