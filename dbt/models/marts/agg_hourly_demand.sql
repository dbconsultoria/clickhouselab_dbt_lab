{{ config(materialized='materialized_view') }}

select
    toHour(pickup_datetime)  as hour_of_day,
    count()                  as trip_count,
    avg(fare_amount)         as avg_fare
from {{ ref('fct_trips') }}
group by hour_of_day
order by hour_of_day
