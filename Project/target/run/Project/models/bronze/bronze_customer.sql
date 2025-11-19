
  
    
        create or replace table `dbt-tutorial_prod`.`bronze`.`bronze_customer`
      
      
    using delta
  
      
      
      
      
      
      
      
      as
      select * from `dbt-tutorial_prod`.`source`.`dim_customer`
  