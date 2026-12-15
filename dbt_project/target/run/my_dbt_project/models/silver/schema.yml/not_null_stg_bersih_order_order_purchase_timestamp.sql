select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select order_purchase_timestamp
from "analytics"."public"."stg_bersih_order"
where order_purchase_timestamp is null



      
    ) dbt_internal_test