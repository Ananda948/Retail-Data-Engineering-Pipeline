select
    p.payment_id,
    p.order_id,
    o.customer_id,
    o.store_id,
    o.promotion_id,
    date_format(o.order_date, 'yyyyMMdd') as date_key,
    o.order_date,
    p.amount
from {{ ref('stg_payments') }} p
inner join {{ ref('stg_orders') }} o
    on p.order_id = o.order_id