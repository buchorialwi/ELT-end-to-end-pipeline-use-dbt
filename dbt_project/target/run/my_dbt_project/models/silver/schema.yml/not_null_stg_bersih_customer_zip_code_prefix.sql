select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select zip_code_prefix
from "analytics"."public"."stg_bersih_customer"
where zip_code_prefix is null



      
    ) dbt_internal_test