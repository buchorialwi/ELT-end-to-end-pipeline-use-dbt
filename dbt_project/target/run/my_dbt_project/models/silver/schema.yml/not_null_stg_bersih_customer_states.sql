select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select states
from "analytics"."public"."stg_bersih_customer"
where states is null



      
    ) dbt_internal_test