--1. Count
SELECT 
  COUNT(*) AS total_order,
  COUNT(DISTINCT order_id) AS total_order2,
  SUM(num_of_item) AS total_item
FROM bigquery-public-data.thelook_ecommerce.orders
--gimana caranya mau ambil total order selama 2025
WHERE created_at BETWEEN '2025-01-01' and '2025-12-31';

--berapa banyak total order dan total item dari masingmasing gender selama tahun 2026
--penulisan group by (untuk dimension) baiknya kesamping dan bisa diganti angka
--urutan: WHERE, GROUP BY, atau HAVING BY, ORDER BY --> LIMIT
SELECT 
  gender, 
  status,
  COUNT(*) AS total_order,
  COUNT(DISTINCT order_id) AS total_order2,
  SUM(num_of_item) AS total_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE created_at BETWEEN '2025-01-01' and '2025-12-31'
GROUP BY 1,2
ORDER BY 1 DESC;

-- mau ambil total order >5000
SELECT 
  status,
  SUM(num_of_item) AS total_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE created_at BETWEEN '2025-01-01' and '2025-12-31'
GROUP BY 1
HAVING SUM(num_of_item)>5000

--brp banyak rata-rata item yang dibeli untuk setiap stautus selama tahun 2025
SELECT 
 status,
 AVG(num_of_item) AS total_item
 FROM bigquery-public-data.thelook_ecommerce.orders
WHERE created_at BETWEEN '2025-01-01' and '2025-12-31'
GROUP BY 1;

SELECT
 status,
 user_id,
 ROUND(AVG(num_of_item),3) AS avg_total_item,
 AVG(ROUND(num_of_item,3)) AS new_item_data,
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE created_at BETWEEN '2025-01-01' and '2025-12-31'
GROUP BY 1,2;

--keluarin status gender, total_item, rata-rata item, nilai min item, dan nilai maz dalam 1 query
SELECT
 status,
 gender,
 SUM(num_of_item) AS total_item,
 ROUND(AVG(num_of_item),2) AS rata_rata_item,
 MIN(num_of_item) AS Min_item,
 MAX(num_of_item) AS Max_item,
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE created_at BETWEEN '2025-01-01' and '2025-12-31'
GROUP BY 1,2
HAVING total_item>500 
ORDER BY 1,2;


--berapa jumlah order dengan status shipped
SELECT
 status,
 COUNT(DISTINCT order_id) AS total_order,
 SUM(num_of_item) as total_item_shipped
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status = 'shipped'
GROUP BY 1;

-- Untuk produk kategori Jeans, brp mean cost dan mean retail price? bulatkan 2 angka di blkg koma
SELECT
 category,
 ROUND(AVG(cost),2) AS rata_cost,
 ROUND(AVG(retail_price),2) AS rata_retail
FROM bigquery-public-data.thelook_ecommerce.products
WHERE category IN ('Jeans', 'Socks')
GROUP BY 1;

-- Latihan Mandiri -Aggregation & Group By
SELECT
 status,
 COUNT(DISTINCT order_id) AS jumlah_order,
 SUM(num_of_item) AS total_item,
 ROUND(AVG(num_of_item),2) AS mean_item_per_order,
 MIN(num_of_item) as min_items,
 MAX(num_of_item) as max_items
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE created_at BETWEEN '2025-01-01' and '2025-12-31'
GROUP BY 1;



