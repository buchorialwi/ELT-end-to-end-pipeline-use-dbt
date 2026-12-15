
    
    

with all_values as (

    select
        payment_type as value_field,
        count(*) as n_records

    from "analytics"."public"."fct_order_item"
    group by payment_type

)

select *
from all_values
where value_field not in (
    'credit_card','boleto','voucher','debit_card','not_defined'
)


