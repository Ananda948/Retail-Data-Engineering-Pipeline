-- stg_employees.sql
select
    cast(employee_id as bigint) as employee_id,
    cast(store_id as bigint) as store_id,
    cast(salary as decimal(12,2)) as salary
from {{ source('retail_bronze', 'employees') }}