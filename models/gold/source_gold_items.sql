WITH dedup_query AS
(
SELECT
    *,
    ROW_NUMBER() OVER (PARTITION BY id ORDER BY UpDate DESC) as deduplication_id
FROM
    {{source ('source','items')}}
)

SELECT
    id,
    name,
    category,
    UpDate
FROM    
    dedup_query
WHERE
    deduplication_id = 1