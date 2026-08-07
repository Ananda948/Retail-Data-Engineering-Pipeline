-- stg_suppliers.sql
select
    cast(supplier_id as bigint) as supplier_id,
    trim(country) as country
from {{ source('retail_bronze', 'suppliers') }}