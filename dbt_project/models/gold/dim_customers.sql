select
    customer_id,
    unique_id,
    zip_code_prefix,
    city,
    states
from {{ ref('stg_bersih_customer') }}