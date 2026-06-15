{{ config(materialized='table') }}

select
    trip_id,
    pickup_datetime,
    dropoff_datetime,
    pickup_longitude,
    pickup_latitude,
    dropoff_longitude,
    dropoff_latitude,
    passenger_count,
    trip_distance,
    fare_amount,
    tip_amount,
    total_amount,
    payment_type,
    pickup_ntaname,
    dropoff_ntaname,
    duration_minutes,
    speed_mph,
    tip_pct,
    time_of_day
from {{ ref('int_trips_enriched') }}
