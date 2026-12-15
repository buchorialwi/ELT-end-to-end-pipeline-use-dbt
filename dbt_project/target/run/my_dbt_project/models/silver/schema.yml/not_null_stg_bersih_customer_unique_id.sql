select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select unique_id
from "analytics"."public"."stg_bersih_customer"
where unique_id is null



      
    ) dbt_internal_test