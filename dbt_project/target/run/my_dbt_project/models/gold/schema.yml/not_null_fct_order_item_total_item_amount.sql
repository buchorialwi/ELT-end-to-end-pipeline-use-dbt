select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select total_item_amount
from "analytics"."public"."fct_order_item"
where total_item_amount is null



      
    ) dbt_internal_test