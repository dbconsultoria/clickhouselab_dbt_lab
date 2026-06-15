

  create or replace view `nyc_taxi_dbt`.`dim_payment_type` 
  
    
  
  
    
    
  as (
    select
    payment_type,
    count()           as total_trips,
    avg(fare_amount)  as avg_fare,
    avg(tip_amount)   as avg_tip
from `nyc_taxi_dbt`.`fct_trips`
group by payment_type
order by total_trips desc
    
  )
      
      
                    -- end_of_sql
                    
                    