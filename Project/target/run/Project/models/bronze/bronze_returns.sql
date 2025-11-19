
  
    
        create or replace table `dbt-tutorial_prod`.`bronze`.`bronze_returns`
      
      
    using delta
  
      
      
      
      
      
      
      
      as
      select * from `dbt-tutorial_prod`.`source`.`fact_returns`
  