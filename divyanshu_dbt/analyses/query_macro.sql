SELECT 
    sales_id,
    quantity,
    unit_price,
    {{multiply ('quantity', 'unit_price')}} as revenue
FROM
    {{ ref('bronze_sales') }}