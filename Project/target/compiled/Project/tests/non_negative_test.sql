SELECT *
FROM `dbt-tutorial_prod`.`bronze`.`bronze_sales`
WHERE gross_amount < 0 AND net_amount < 0