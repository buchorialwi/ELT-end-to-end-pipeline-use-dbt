select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select total_order_payment
from "analytics"."public"."fct_order_item"
where total_order_payment is null



      
    ) dbt_internal_test