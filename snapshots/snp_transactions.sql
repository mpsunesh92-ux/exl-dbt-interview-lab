{% snapshot snp_transactions %}
    {{    config(
            target_schema='SNAPSHOTS',
            unique_key='txn_id',
            strategy='check',
            check_cols=['amount', 'status'],
            invalidate_hard_deletes=false

                ) 
    }}

    select 
        txn_id,
        account_id,
        amount,
        status,
        updated_at
        from {{ ref('stg_transactions')}}
{% endsnapshot %}