-- testing slim ci

{{ config( materialized = 'incremental',
           unique_key='account_id',
           incremental_strategy='merge',
           transient=false  )}}

select DISTINCT
MD5(account_id) AS account_sk,
account_id,
'ACTIVE' as account_status,
CURRENT_TIMESTAMP() AS created_at
from {{ref('stg_transactions')}}