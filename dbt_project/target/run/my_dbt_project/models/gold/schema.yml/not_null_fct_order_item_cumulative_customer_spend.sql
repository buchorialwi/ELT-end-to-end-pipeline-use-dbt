select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select cumulative_customer_spend
from "analytics"."public"."fct_order_item"
where cumulative_customer_spend is null



      
    ) dbt_internal_test