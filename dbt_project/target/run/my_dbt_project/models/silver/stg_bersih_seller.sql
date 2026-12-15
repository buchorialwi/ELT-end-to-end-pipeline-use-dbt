
  
    

  create  table "analytics"."public"."stg_bersih_seller__dbt_tmp"
  
  
    as
  
  (
    select distinct
seller_id,
seller_zip_code_prefix,
seller_city,
lower(trim(seller_state)) as seller_state
from "analytics"."public"."olist_sellers_dataset"
  );
  