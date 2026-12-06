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
    f.txn_id,
    COALESCE(d.account_sk, '-1') AS account_sk,
    f.account_id,
    {{ mask_pii('f.account_id') }} AS masked_account_id,
    f.amount,
    f.total_fees,
    f.net_amount,
    f.status,
    f.updated_at,
    CURRENT_TIMESTAMP()::TIMESTAMP_LTZ AS dbt_updated_at
FROM {{ ref('int_transactions_enriched') }} f
LEFT JOIN {{ ref('dim_accounts') }} d
    ON f.account_id = d.account_id

{% if is_incremental() and var('load_mode','DAILY')=='DAILY' %}
 where updated_at >= (select DATEADD('day',-3,max(updated_at))
 from {{this}}       )

{% endif %}
