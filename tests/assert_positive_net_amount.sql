SELECT
    txn_id,
    account_id,
    amount,
    total_fees,
    net_amount,
    status
    from {{ ref('fct_transactions') }}
    where net_amount < 0 