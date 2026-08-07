-- stg_categories.sql
select
    cast(category_id as bigint) as category_id,
    trim(category_name) as category_name
from {{ source('retail_bronze', 'categories') }}