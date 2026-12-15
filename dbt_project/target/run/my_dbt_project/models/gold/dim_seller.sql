
  
    

  create  table "analytics"."public"."dim_seller__dbt_tmp"
  
  
    as
  
  (
    select
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state
from "analytics"."public"."stg_bersih_seller"
  );
  