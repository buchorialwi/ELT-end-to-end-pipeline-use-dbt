select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      select
    order_id,
    order_item_id,
    item_price,
    item_freight_value,
    total_item_amount
from "analytics"."public"."fct_order_item"
where item_price < 0
   or item_freight_value < 0
   or total_item_amount < 0
      
    ) dbt_internal_test