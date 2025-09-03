{{ config(materialized='view') }}

SELECT
    id as customer_id,
    name as customer_name,
    email,
    phone,
    created_date,
    account_type,
    annual_revenue,
    industry,
    _dlt_load_id,
    _dlt_id
FROM {{ source('raw_data', 'salesforce__accounts') }}
WHERE _dlt_load_id = (
    SELECT MAX(_dlt_load_id) 
    FROM {{ source('raw_data', 'salesforce__accounts') }}
)