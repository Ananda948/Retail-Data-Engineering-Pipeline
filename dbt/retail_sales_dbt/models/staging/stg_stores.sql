-- stg_stores.sql
select
    cast(store_id as bigint) as store_id,
    trim(city) as city
from {{ source('retail_bronze', 'stores') }}