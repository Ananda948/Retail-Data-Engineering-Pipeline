-- stg_shipments.sql
select
    cast(shipment_id as bigint) as shipment_id,
    cast(order_id as bigint) as order_id,
    lower(trim(status)) as status
from {{ source('retail_bronze', 'shipments') }}