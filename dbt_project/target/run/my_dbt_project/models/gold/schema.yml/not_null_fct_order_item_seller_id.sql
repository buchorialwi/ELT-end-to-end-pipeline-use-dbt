select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select seller_id
from "analytics"."public"."fct_order_item"
where seller_id is null



      
    ) dbt_internal_test