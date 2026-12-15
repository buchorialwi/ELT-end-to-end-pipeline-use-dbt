
  
    

  create  table "analytics"."public"."fct_order_item__dbt_tmp"
  
  
    as
  
  (
    -- 
with order_payments as (
    select
        order_id,
        max(payment_type) as payment_type,
        max(payment_installments) as payment_installments,
        sum(payment_value) as total_order_payment
    from "analytics"."public"."dim_order_payment"
    group by order_id
)

select
    oi.order_id,
    oi.order_item_id,
    oi.product_id,
    oi.seller_id,
    o.customer_id,
    coalesce(op.payment_type, 'not_defined') as payment_type,
    coalesce(op.payment_installments, 1) as payment_installments,
    coalesce(op.total_order_payment, 0) as total_order_payment,
    oi.price as item_price,
    oi.freight_value as item_freight_value,
    (oi.price + oi.freight_value) as total_item_amount,
    sum(oi.price) over (
        partition by o.customer_id
        order by o.order_purchase_timestamp, oi.order_id, oi.order_item_id
        rows between unbounded preceding and current row
    ) as cumulative_customer_spend
from "analytics"."public"."stg_bersih_order_item" as oi
left join "analytics"."public"."dim_order" as o
    on o.order_id = oi.order_id
left join "analytics"."public"."dim_product" as dp
    on dp.product_id = oi.product_id
left join "analytics"."public"."dim_seller" as sl
    on sl.seller_id = oi.seller_id
left join order_payments as op
    on op.order_id = oi.order_id
  );
  