




SELECT

    sales_id
    ,

    date_sk
    ,

    gross_amount
    


FROM `dbt_tutorial_dev`.`bronze`.`bronze_sales`


WHERE date_sk > 3
