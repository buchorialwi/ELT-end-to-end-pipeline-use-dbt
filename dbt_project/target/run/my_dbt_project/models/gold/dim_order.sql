
  
    

  create  table "analytics"."public"."dim_order__dbt_tmp"
  
  
    as
  
  (
    select 
order_id,
dc.customer_id,
order_status,
order_purchase_timestamp,
order_approved_at,
order_delivered_carrier_date,
order_delivered_customer_date,
order_estimated_delivery_date
from "analytics"."public"."stg_bersih_order" as sbo
join "analytics"."public"."dim_customers" as dc on sbo.customer_id = dc.customer_id
  );
  