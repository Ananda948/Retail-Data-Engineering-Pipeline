select
    r.return_id,
    r.order_item_id,
    oi.order_id,
    oi.product_id,
    o.customer_id,
    o.store_id,
    date_format(o.order_date, 'yyyyMMdd') as date_key,
    o.order_date,
    r.refund
from {{ ref('stg_returns') }} r
inner join {{ ref('stg_order_items') }} oi
    on r.order_item_id = oi.order_item_id
inner join {{ ref('stg_orders') }} o
    on oi.order_id = o.order_id