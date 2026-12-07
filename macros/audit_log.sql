{% macro log_model_run(status) %}
    CREATE TABLE IF NOT EXISTS {{ target.database }}.{{ target.schema }}.DBT_AUDIT_LOG(
        model_name VARCHAR,
        satus VARCHAR,
        logged_at TIMESTAMP_NTZ
    );

    INSERT INTO {{ target.database }}.{{ target.schema }}.DBT_AUDIT_LOG(model_name,satus,logged_at)
    VALUES('{{this.name}}', '{{status}}' , CURRENT_TIMESTAMP())
    
{% endmacro %}