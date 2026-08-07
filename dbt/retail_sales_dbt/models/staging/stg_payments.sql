-- stg_payments.sql
select
    cast(payment_id as bigint) as payment_id,
    cast(order_id as bigint) as order_id,
    cast(amount as decimal(12,2)) as amount
from {{ source('retail_bronze', 'payments') }}