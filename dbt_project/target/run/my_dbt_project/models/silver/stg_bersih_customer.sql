
  
    

  create  table "analytics"."public"."stg_bersih_customer__dbt_tmp"
  
  
    as
  
  (
    select distinct
customer_id,
customer_unique_id as unique_id,
customer_zip_code_prefix as zip_code_prefix,
lower(trim(customer_city)) as city,
lower(trim(customer_state)) as states
from "analytics"."public"."olist_customers_dataset"
  );
  