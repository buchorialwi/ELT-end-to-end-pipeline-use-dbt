select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select product_id
from "analytics"."public"."stg_bersih_products_dataset"
where product_id is null



      
    ) dbt_internal_test