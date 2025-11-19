
  
    
        create or replace table `dbt-tutorial_prod`.`silver`.`silver_salesinfo`
      
      
    using delta
  
      
      
      
      
      
      
      
      as
      WITH sales AS (
    SELECT
        sales_id,
        product_sk,
        customer_sk,
        gross_amount,
        payment_method
    FROM `dbt-tutorial_prod`.`bronze`.`bronze_sales`
),
bronze_products AS (
    SELECT
        product_sk,
        category
    FROM `dbt-tutorial_prod`.`bronze`.`bronze_product`
),
customer AS (
    SELECT
        customer_sk,
        gender
    FROM `dbt-tutorial_prod`.`bronze`.`bronze_customer`
)

SELECT
    products.category,
    customer.gender,
    SUM(sales.gross_amount) AS total_sales
FROM sales
JOIN bronze_products AS products ON sales.product_sk = products.product_sk
JOIN customer ON sales.customer_sk = customer.customer_sk
GROUP BY
    products.category,
    customer.gender
ORDER BY
    total_sales DESC
  