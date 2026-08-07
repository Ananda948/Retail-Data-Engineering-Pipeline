-- stg_returns.sql
select
    cast(return_id as bigint) as return_id,
    cast(order_item_id as bigint) as order_item_id,
    cast(refund as decimal(12,2)) as refund
from {{ source('retail_bronze', 'returns') }}