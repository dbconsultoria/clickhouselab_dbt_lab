

  create or replace view `nyc_taxi_dbt`.`int_trips_enriched` 
  
    
  
  
    
    
  as (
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

    dateDiff('minute', pickup_datetime, dropoff_datetime)           as duration_minutes,

    if(
        dateDiff('minute', pickup_datetime, dropoff_datetime) > 0,
        trip_distance / (dateDiff('minute', pickup_datetime, dropoff_datetime) / 60.0),
        toFloat32(0)
    )                                                               as speed_mph,

    if(fare_amount > 0, tip_amount / fare_amount * 100.0, toFloat32(0))
                                                                    as tip_pct,

    multiIf(
        toHour(pickup_datetime) >= 6  and toHour(pickup_datetime) < 12, 'morning',
        toHour(pickup_datetime) >= 12 and toHour(pickup_datetime) < 17, 'afternoon',
        toHour(pickup_datetime) >= 17 and toHour(pickup_datetime) < 21, 'evening',
        'night'
    )                                                               as time_of_day

from `nyc_taxi_dbt`.`stg_trips`
    
  )
      
      
                    -- end_of_sql
                    
                    