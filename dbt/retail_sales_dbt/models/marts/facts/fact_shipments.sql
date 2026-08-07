select
    s.shipment_id,
    s.order_id,
    o.customer_id,
    o.store_id,
    date_format(o.order_date, 'yyyyMMdd') as date_key,
    o.order_date,
    s.status
from {{ ref('stg_shipments') }} s
inner join {{ ref('stg_orders') }} o
    on s.order_id = o.order_id