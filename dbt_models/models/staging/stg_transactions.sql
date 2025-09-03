{{ config(materialized='view') }}

SELECT
    id as transaction_id,
    customer as customer_id,
    amount,
    currency,
    status,
    created as transaction_date,
    description,
    payment_method,
    _dlt_load_id,
    _dlt_id
FROM {{ source('raw_data', 'stripe__charges') }}
WHERE _dlt_load_id = (
    SELECT MAX(_dlt_load_id) 
    FROM {{ source('raw_data', 'stripe__charges') }}
)
AND status = 'succeeded'