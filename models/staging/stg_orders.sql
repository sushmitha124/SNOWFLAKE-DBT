SELECT
    order_id,
    customer_id,
    order_date,
    amount AS local_amount,
    currency AS local_currency,
    -- Execute standard Jinja currency conversion macro
    {{ convert_currency('amount', 'currency') }} AS amount_usd,
    UPPER(status) AS status,
    updated_at
FROM legacy_retail_db.raw.orders
WHERE order_id IS NOT NULL