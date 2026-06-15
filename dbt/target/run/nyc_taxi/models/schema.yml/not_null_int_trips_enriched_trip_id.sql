
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select trip_id
from `nyc_taxi_dbt`.`int_trips_enriched`
where trip_id is null



  
  
    ) dbt_internal_test