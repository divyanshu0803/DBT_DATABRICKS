WITH return1 AS (
  SELECT 
    sales_id,
    store_sk,
    product_sk,
    returned_qty,
    return_reason,
    refund_amount
  FROM {{ ref('bronze_returns') }}
),

products AS (
  SELECT
    product_sk,
    category,
    department
  FROM {{ ref('bronze_product') }}
),

store AS (
  SELECT 
    store_sk,
    city,
    region
  FROM {{ ref('bronze_store') }}
),

return_info AS (
SELECT
    return1.sales_id,
    return1.returned_qty,
    return1.return_reason,
    return1.refund_amount,
    products.category,
    products.department,
    store.city,
    store.region
FROM return1
JOIN products
  ON return1.product_sk = products.product_sk
JOIN store
  ON return1.store_sk = store.store_sk

)

SELECT
    department,
    category,
    return_reason,
    SUM(returned_qty) AS total_return_qty,
    SUM(refund_amount) AS total_refund_amount
FROM return_info
GROUP BY
    department,
    category,
    return_reason
ORDER BY
    total_return_qty DESC;

