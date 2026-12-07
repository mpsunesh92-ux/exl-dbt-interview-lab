{% macro mask_pii(column_name) %}
    {% if target.name == 'PROD' %}
        SHA2({{column_name}},256)
    {% else %}
        CONCAT('MASKED_',RIGHT({{column_name}}, 3))
    {% endif %}
{% endmacro %}
