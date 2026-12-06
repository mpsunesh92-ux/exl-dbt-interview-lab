{{ config( materialized = 'table' )}}

select DISTINCT
account_id,
'ACTIVE' as account_status,
CURRENT_TIMESTAMP() AS created_at
from {{ref('stg_transactions')}}