{{
    config(
        materialized='incremental',
        unique_key='txn_id',
        incremental_strategy='merge',
        on_schema_change='append_new_columns',
        transient=false,
        pre_hook="{{ log_model_run('STARTED') }}",
        post_hook="{{ log_model_run('SUCCESS') }}"

        )
}}

SELECT
    txn_id,
    account_id,
    {{ mask_pii('account_id') }} AS masked_account_id,
    amount,
    total_fees,
    net_amount,
    status,
    updated_at,
    CURRENT_TIMESTAMP()::TIMESTAMP_LTZ AS dbt_updated_at
FROM {{ ref('int_transactions_enriched') }}

{% if is_incremental() and var('load_mode','DAILY')=='DAILY' %}
 where updated_at >= (select DATEADD('day',-3,max(updated_at))
 from {{this}}       )

{% endif %}
