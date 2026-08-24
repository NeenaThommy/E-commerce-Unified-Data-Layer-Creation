with source as (
    select * from {{source('tpch','supplier')}}
),
renamed as (
    select
           S_SUPPKEY as supplier_key,
           S_NAME as supplier_name,
           S_COMMENT as supplier_comment,
           S_ACCTBAL as account_balance ,
           S_NATIONKEY as nation_key                 
    from source
)

select * from renamed