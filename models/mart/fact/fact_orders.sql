{{
config (
    materialized='incremental',
    unique_key='order_key',
    incermental_strategy='merge'
) 
}}

select * from {{ref('int_order_items')}}

{% if is_incremental() %}
when ship_date  > (select max(ship_date ) from {{this}})
{% endif %}
