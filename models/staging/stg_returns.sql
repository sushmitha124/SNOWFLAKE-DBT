SELECT
    return_id,
    order_id,
    return_date,
    -- Snowflake specific JSON parsing syntax
    PARSE_JSON(return_metadata):reason::VARCHAR AS return_reason,
    PARSE_JSON(return_metadata):refund_amount::DECIMAL(10,2) AS refund_amount_usd
FROM legacy_retail_db.raw.returns