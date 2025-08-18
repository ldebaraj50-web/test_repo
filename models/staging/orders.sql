{{ config (Materialized = 'table') }}

with
    order_tab as (
        select id as order_id, user_id as customer_id, order_date, status
        from {{ source("db_shared_schema", "raw_order") }}
    )

select *
from order_tab 
