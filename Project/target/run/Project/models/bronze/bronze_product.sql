
  
  
  create or replace view `dbt-tutorial_prod`.`bronze`.`bronze_product`
  
  as (
    select * from `dbt-tutorial_prod`.`source`.`dim_product`
  )
