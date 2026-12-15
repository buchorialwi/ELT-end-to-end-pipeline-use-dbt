
    
    

with child as (
    select product_id as from_field
    from "analytics"."public"."stg_bersih_order_item"
    where product_id is not null
),

parent as (
    select product_id as to_field
    from "analytics"."public"."stg_bersih_products_dataset"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


