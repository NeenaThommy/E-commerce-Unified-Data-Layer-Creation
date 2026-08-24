{{config (
    materialized='incremental'
    unique_key='order_key'
    incermental_strategy='merge'
) }}

with order_items as (
    select * from {{ref('int_order_items')}}
    
)