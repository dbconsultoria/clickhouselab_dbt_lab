

  create or replace view `nyc_taxi_dbt`.`stg_trips` 
  
    
  
  
    
    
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
    dropoff_ntaname
from `nyc_taxi`.`trips`
    
  )
      
      
                    -- end_of_sql
                    
                    