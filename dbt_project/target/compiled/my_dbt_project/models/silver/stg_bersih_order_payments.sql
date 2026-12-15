select distinct
order_id,
payment_sequential,
payment_type,
payment_installments,
payment_value
from "analytics"."public"."olist_order_payments_dataset"