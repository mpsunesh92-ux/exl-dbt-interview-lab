
{{
    config(materialized='view')
}}

select 
        dbt_scd_id AS transaction_sk,
        txn_id,
        account_id,
        amount,
        status,
        updated_at,
        dbt_valied_from as effective_start_date,
        COALESCE(dbt_valied_to,'9999-12-31'::TIMESTAMP_NTZ) AS effective_end_date,
        case when dbt_valied_to is null then TRUE else FALSE END AS IS_CURRENT

from {{ ref('snp_transactions')}}