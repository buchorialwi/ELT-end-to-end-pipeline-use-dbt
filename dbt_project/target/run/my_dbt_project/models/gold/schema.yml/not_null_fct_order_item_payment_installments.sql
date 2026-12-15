select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select payment_installments
from "analytics"."public"."fct_order_item"
where payment_installments is null



      
    ) dbt_internal_test