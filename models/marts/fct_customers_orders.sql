{{
  config(
    materialized='table'
  )
}}
SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    o.amount_usd,
    o.status,
    COALESCE(r.refund_amount_usd, 0.00) AS refund_amount_usd,
    CASE 
        WHEN r.return_id IS NOT NULL THEN 'RETURNED'
        ELSE o.status
    END AS final_status,
    r.return_reason,
    o.updated_at
FROM {{ ref('stg_orders') }} o
LEFT JOIN {{ ref('stg_returns') }} r ON o.order_id = r.order_id