WITH dedup_query as
(
SELECT
  *,
  row_number() over(PARTITION BY id ORDER BY updateDate Desc) AS deduplication_id
FROM
  {{ source('source', 'items') }}

)
SELECT 
  id,
  name,
  category,
  updateDate
FROM
  dedup_query
WHERE 
  deduplication_id = 1