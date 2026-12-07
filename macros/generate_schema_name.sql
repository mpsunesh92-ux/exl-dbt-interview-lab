{% macro genrate_schema_name(custom_schema_name=none , node=none) -%}
    {%- set default_schema_name = target.schema | trim | upper -%}
    {%- if custom_database_name is not none  -%}
        {%- if target.name | trim | upper in ['PROD','PRD','QA'] -%}
            {{ custom_database_name | trim | upper }}
        {%- else -%}
            {{ default_schema_name }}_{{ custom_database_name | trim | upper }}
        {%- endif -%}
    {%- else -%}
            {{ default_schema_name }}
    {%- endif -%}
{%- endmacro %}

