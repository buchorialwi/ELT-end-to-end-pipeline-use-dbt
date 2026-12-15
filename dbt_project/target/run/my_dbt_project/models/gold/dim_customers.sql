
  
    

  create  table "analytics"."public"."dim_customers__dbt_tmp"
  
  
    as
  
  (
    select
    customer_id,
    unique_id,
    zip_code_prefix,
    city,
    states
from "analytics"."public"."stg_bersih_customer"
  );
  