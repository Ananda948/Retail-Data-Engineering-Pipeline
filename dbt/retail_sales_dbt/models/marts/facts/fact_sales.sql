with order_items as (
    select
        order_item_id,
        order_id,
        product_id,
        qty,
        price
    from {{ ref('stg_order_items') }}
),

orders as (
    select
        order_id,
        customer_id,
        store_id,
        order_date,
        promotion_id
    from {{ ref('stg_orders') }}
),

promotions as (
    select
        promotion_id,
        discount
    from {{ ref('stg_promotions') }}
)

select
    oi.order_item_id,
    oi.order_id,

    o.customer_id,
    oi.product_id,
    o.store_id,
    o.promotion_id,

    date_format(o.order_date, 'yyyyMMdd') as date_key,
    o.order_date,

    oi.qty,
    oi.price,

    oi.qty * oi.price as gross_sales,

    coalesce(p.discount, 0) as discount_percent,

    (oi.qty * oi.price)
        * (coalesce(p.discount, 0) / 100.0) as discount_amount,

    (oi.qty * oi.price)
        * (1 - (coalesce(p.discount, 0) / 100.0)) as net_sales

from order_items oi

inner join orders o
    on oi.order_id = o.order_id

left join promotions p
    on o.promotion_id = p.promotion_id