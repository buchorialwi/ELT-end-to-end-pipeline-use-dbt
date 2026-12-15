
  
    

  create  table "analytics"."public"."dim_order_payment__dbt_tmp"
  
  
    as
  
  (
    select
order_id,
payment_sequential,
payment_type,
payment_installments,
payment_value
from "analytics"."public"."stg_bersih_order_payments"
  );
  