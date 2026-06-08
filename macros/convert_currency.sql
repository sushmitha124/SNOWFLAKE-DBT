{% macro convert_currency(amount_col, currency_col) %}
    CASE 
        WHEN {{ currency_col }} = 'USD' THEN {{ amount_col }}
        WHEN {{ currency_col }} = 'EUR' THEN {{ amount_col }} * 1.08
        WHEN {{ currency_col }} = 'GBP' THEN {{ amount_col }} * 1.25
        WHEN {{ currency_col }} = 'INR' THEN {{ amount_col }} * 0.012
        ELSE {{ amount_col }}
    END
{% endmacro %}