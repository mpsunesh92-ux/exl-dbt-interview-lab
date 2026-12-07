{% macro generate_database_name(custom_database_name=none, node=none) -%}
    {%- set default_databse = target.database | trim | upper -%}
        {%- if custom_database_name is not none and target.name| trim | upper in ['PRD','PROD','QA'] -%}
                {{ custom_database_name| trim | upper }}
        {%- else -%}
                {{ default_databse }}
        {%- endif -%}
{%- endmacro %}