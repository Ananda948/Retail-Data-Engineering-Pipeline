-- stg_promotions.sql
select
    cast(promotion_id as bigint) as promotion_id,
    cast(discount as decimal(5,2)) as discount
from {{ source('retail_bronze', 'promotions') }}