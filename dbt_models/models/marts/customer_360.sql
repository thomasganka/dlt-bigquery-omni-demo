{{ config(
    materialized='table',
    cluster_by=['customer_id', 'industry']
) }}

WITH customer_transactions AS (
    SELECT
        customer_id,
        COUNT(*) as total_transactions,
        SUM(amount) as total_revenue,
        AVG(amount) as avg_transaction_value,
        MAX(transaction_date) as last_transaction_date,
        MIN(transaction_date) as first_transaction_date
    FROM {{ ref('stg_transactions') }}
    GROUP BY customer_id
)

SELECT
    c.customer_id,
    c.customer_name,
    c.email,
    c.phone,
    c.created_date,
    c.account_type,
    c.annual_revenue,
    c.industry,
    COALESCE(t.total_transactions, 0) as total_transactions,
    COALESCE(t.total_revenue, 0) as total_revenue,
    COALESCE(t.avg_transaction_value, 0) as avg_transaction_value,
    t.last_transaction_date,
    t.first_transaction_date,
    CASE 
        WHEN t.total_revenue >= 100000 THEN 'Enterprise'
        WHEN t.total_revenue >= 10000 THEN 'Mid-Market'
        WHEN t.total_revenue > 0 THEN 'SMB'
        ELSE 'Prospect'
    END as customer_segment,
    DATE_DIFF(CURRENT_DATE(), DATE(t.last_transaction_date), DAY) as days_since_last_transaction
FROM {{ ref('stg_customers') }} c
LEFT JOIN customer_transactions t ON c.customer_id = t.customer_id