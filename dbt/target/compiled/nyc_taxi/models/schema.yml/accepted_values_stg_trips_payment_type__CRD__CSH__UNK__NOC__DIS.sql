
    
    

with all_values as (

    select
        payment_type as value_field,
        count(*) as n_records

    from `nyc_taxi_dbt`.`stg_trips`
    group by payment_type

)

select *
from all_values
where value_field not in (
    'CRD','CSH','UNK','NOC','DIS'
)


