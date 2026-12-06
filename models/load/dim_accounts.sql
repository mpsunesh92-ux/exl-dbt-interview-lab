{{ config( materialized = 'table' )}}

select DISTINCT
MD5(account_id) AS account_sk,
account_id,
'ACTIVE' as account_status,
CURRENT_TIMESTAMP() AS created_at
from {{ref('stg_transactions')}}