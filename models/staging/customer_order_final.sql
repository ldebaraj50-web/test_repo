{{ config (Materialized = 'table') }}

select * from {{ ref ('customer_data_ephemeral') }}