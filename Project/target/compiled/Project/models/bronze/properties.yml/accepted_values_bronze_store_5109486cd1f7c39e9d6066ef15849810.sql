
    
    

with all_values as (

    select
        store_name as value_field,
        count(*) as n_records

    from `dbt-tutorial_prod`.`bronze`.`bronze_store`
    group by store_name

)

select *
from all_values
where value_field not in (
    'Megamart Manhatten','Megamart Brooklyn','Megamart Austin','Megamart San Jose','Megamart Dallas'
)


