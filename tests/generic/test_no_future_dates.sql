{% test no_future_dates(model , column_name) %}

SELECT * FROM 
{{model}}
where {{column_name}} > CURRENT_TIMESTAMP()

{% endtest %}