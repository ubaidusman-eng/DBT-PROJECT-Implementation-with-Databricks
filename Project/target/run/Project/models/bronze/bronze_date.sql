
  
  
  create or replace view `dbt-tutorial_prod`.`bronze`.`bronze_date`
  
  as (
    select * from `dbt-tutorial_prod`.`source`.`dim_date`
  )
