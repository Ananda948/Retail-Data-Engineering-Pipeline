-- stg_products.sql
select
    cast(product_id as bigint) as product_id,
    cast(category_id as bigint) as category_id,
    cast(supplier_id as bigint) as supplier_id,
    cast(price as decimal(12,2)) as price
from {{ source('retail_bronze', 'products') }}