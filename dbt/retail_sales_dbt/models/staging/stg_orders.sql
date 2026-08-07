-- stg_orders.sql
select
    cast(order_id as bigint) as order_id,
    cast(customer_id as bigint) as customer_id,
    cast(store_id as bigint) as store_id,
    cast(order_date as date) as order_date,
    cast(promotion_id as bigint) as promotion_id
from {{ source('retail_bronze', 'orders') }}