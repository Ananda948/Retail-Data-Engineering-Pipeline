-- stg_customers.sql
select
    cast(customer_id as bigint) as customer_id,
    trim(city) as city,
    cast(signup_date as date) as signup_date
from {{ source('retail_bronze', 'customers') }}