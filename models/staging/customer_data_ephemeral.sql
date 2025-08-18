{{ config(Materialized="ephemeral") }}

with
    customer_tab as (
        select customer_id, first_name, last_name from {{ ref("customer") }}
    ),

    order_tab as (
        select order_id, customer_id, order_date, status from {{ ref("orders") }}
    ),

    order_data as (
        select
            customer_id,
            count(order_id) total_order_placed,
            max(order_date) most_recent_order,
            min(order_date) first_order
        from orders
        group by customer_id
    ),

    final as (

        select
            customer.customer_id,
            customer.first_name,
            customer.last_name,
            orders.first_order,
            orders.most_recent_order,
            coalesce(orders.total_order_placed, 0) as number_of_orders
        from customer_tab customer
        left join order_data orders using (customer_id)
    )

select *
from final
