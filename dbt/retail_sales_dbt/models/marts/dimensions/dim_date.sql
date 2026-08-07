with date_range as (
    select
        min(order_date) as min_date,
        max(order_date) as max_date
    from {{ ref('stg_orders') }}
),

calendar as (
    select explode(
        sequence(
            min_date,
            max_date,
            interval 1 day
        )
    ) as date
    from date_range
)

select
    date_format(date, 'yyyyMMdd') as date_key,
    date,
    year(date) as year,
    quarter(date) as quarter,
    month(date) as month,
    date_format(date, 'MMMM') as month_name,
    day(date) as day,
    date_format(date, 'EEEE') as day_name,
    weekofyear(date) as week_of_year
from calendar