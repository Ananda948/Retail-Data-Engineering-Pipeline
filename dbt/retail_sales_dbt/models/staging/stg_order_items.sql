-- stg_order_items.sql
select
    cast(order_item_id as bigint) as order_item_id,
    cast(order_id as bigint) as order_id,
    cast(product_id as bigint) as product_id,
    cast(qty as int) as qty,
    cast(price as decimal(12,2)) as price
from {{ source('retail_bronze', 'order_items') }}