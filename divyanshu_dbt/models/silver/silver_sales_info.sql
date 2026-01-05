WITH sales AS 
(
  SELECT
    sales_id,
    product_sk,
    customer_sk,
    {{multiply('quantity', 'unit_price')}} AS calculated_gross_amount,
    gross_amount,
    payment_method
  FROM
    {{ref("bronze_sales")}}
),

products AS
(
  SELECT
    product_sk,
    category
  FROM
    {{ ref('bronze_product') }}
),

customer AS
(
  SELECT
    customer_sk,
    gender
  FROM
    {{ ref('bronze_customer') }}
),

joined_query AS (
SELECT
  sales.sales_id,
  sales.calculated_gross_amount,
  sales.gross_amount,
  sales.payment_method,
  products.category,
  customer.gender
FROM
  sales
join
  products on sales.product_sk = products.product_sk
join
  customer on sales.customer_sk = customer.customer_sk

)

SELECT 
  category,
  gender,
  SUM(calculated_gross_amount) AS total_sales
FROM 
  joined_query
GROUP BY 
  1,2
ORDER BY 3 DESC