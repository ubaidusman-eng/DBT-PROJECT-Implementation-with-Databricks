
  
    
        create or replace table `dbt-tutorial_prod`.`bronze`.`bronze_sales`
      
      
    using delta
  
      
      
      
      
      
      
      
      as
      select * from `dbt-tutorial_prod`.`source`.`fact_sales`
  