with source as (
        select * from `dbt_tutorial_dev`.`source`.`fact_returns`
  ),
  renamed as (
      select
          `sales_id`,
        `date_sk`,
        `store_sk`,
        `product_sk`,
        `returned_qty`,
        `return_reason`,
        `refund_amount`

      from source
  )
  select * from renamed
    