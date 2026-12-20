--> Slide 5
SELECT *
FROM bigquery-public-data.thelook_ecommerce.users
Limit 20;

--> Slide 6
Select order_id, status, created_at
FROM bigquery-public-data.thelook_ecommerce.orders
Limit 10;


Select order_id, status, created_at
FROM bigquery-public-data.thelook_ecommerce.orders
Order by created_at DESC
Limit 10;


Select order_id, status, created_at
FROM bigquery-public-data.thelook_ecommerce.orders
Where status='Complete'
Limit 10;


Select 
 Distinct status
FROM bigquery-public-data.thelook_ecommerce.orders;


Select order_id, status, created_at
FROM bigquery-public-data.thelook_ecommerce.orders
--WHERE LOWER(status)='complete'
WHERE UPPER(status)='COMPLETE'
Order By created_at ASC
Limit 10;

Select order_id, status, created_at
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status!='Complete'
Limit 5;

--Latihan 1 keluarkan order_id, status, created_at dari tabel order selain status complete.
Select order_id, status, created_at
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status='Complete' OR status='Cancelled'
Limit 5;

Select order_id, status, created_at
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status='Processing'
Limit 10;

--Latihan 2 keluarin order_id, status, created_at, dan num_of_item dengan kondisi status=Complete dan num_of_item>2
Select order_id, status, created_at
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status='Complete'
AND num_of_item>2
Limit 5;

--Latihan 3 
Select order_id, status, created_at
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status='Complete'
--salah, harusnya ngga pakai order by
ORDER BY created_at between '2025-01-01' and '2025-12-31'
Limit 5;

Select order_id, status, created_at
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE created_at >= '2025-01-01' and created_at < '2025-12-31' and status='Complete'
Limit 5;

--pembahasan
SELECT
  order_id,
  status,
  created_at,
  num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE
  status = 'Complete'
  AND created_at between '2025-01-01' and '2025-12-31'
LIMIT 10;

SELECT
  order_id,
  status,
  created_at,
FROM bigquery-public-data.thelook_ecommerce.orders
--where created_at >= '2025-01-01' and created_at < '2026-01-01' and status = 'Complete'
where created_at >= '2025-01-01' and created_at <= '2025-12-31' and status = 'Complete'
limit 10
--latihan
SELECT order_id, status, created_at
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE
 status='Complete'
 AND created_at between '2025-01-01' and '2025-12-31'
LIMIT 10;
