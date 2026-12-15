select distinct
    order_id,
    order_item_id,
    product_id,
    seller_id,
    shipping_limit_date,
    price,
    freight_value
from "analytics"."public"."olist_order_items_dataset"