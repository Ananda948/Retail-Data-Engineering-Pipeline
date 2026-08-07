select
    p.product_id,
    p.category_id,
    c.category_name,
    p.supplier_id,
    s.country as supplier_country,
    p.price
from {{ ref('stg_products') }} p
left join {{ ref('stg_categories') }} c
    on p.category_id = c.category_id
left join {{ ref('stg_suppliers') }} s
    on p.supplier_id = s.supplier_id