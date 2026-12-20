-- kalo mau ngecek status ada apa aja, bisa pakai distinct
-- untuk agregasi, perhatikan penulisan status harus persis, huruf awal berkapital atau pakai LOWER stlh WHERE
-- != dan <> sama, untuk selain dari
SELECT
DISTINCT status
 --order_id,
 --status,
 --num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE LOWER(status) != 'cancelled'

SELECT
 status,
 COUNT(*) as total_orders,
 SUM(num_of_item) as total_items
FROM bigquery-public-data.thelook_ecommerce.orders
-- WHERE status = 'shipped'
GROUP BY status
-- HAVING sum(num_of_item) > 50000
ORDER BY total_orders DESC;

-- agregasi >20000 selain complete
-- query 1
SELECT
 status,
 COUNT(*) as total_orders,
 SUM(num_of_item) as total_items
FROM bigquery-public-data.thelook_ecommerce.orders
GROUP BY status
HAVING sum(num_of_item) > 20000 and status <> 'Complete'
ORDER BY total_orders DESC;

-- query 2
SELECT
 status,
 COUNT(*) as total_orders,
 SUM(num_of_item) as total_items
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status != 'Complete'
GROUP BY status
HAVING sum(num_of_item) > 20000
ORDER BY total_orders DESC;

-- periode 2026 dan total item >15000
-- note: kalo ngefilter WHERE lebih dari 1 jenis, command kategori nya ditulis lagi seperti di created_at
SELECT
 status,
 COUNT(*) as total_orders,
 SUM(num_of_item) as total_items
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE created_at >= '2026-01-01' and created_at < '2027-01-01'
GROUP BY status
HAVING sum(num_of_item) > 15000
ORDER BY total_orders DESC;

-- IN -> termasuk dalam filter
SELECT order_id, status, num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status IN ('Compelete', 'Shipped');
-- NOT IN -> selain atau yg tdk termasuk dalam filter, seperti != tapi bisa lebih dari 1 data
SELECT order_id, status, num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status NOT IN ('Cancelled');
--latihan: complete selain gender female
SELECT order_id, status, gender, num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status IN ('Complete', 'Cancelled') and gender NOT IN ('F');

--BETWEEN
SELECT order_id, status, gender, num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE created_at BETWEEN '2026-01-01' and '2027-01-01';
--NOT BETWEEN
SELECT order_id, status, gender, num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE created_at NOT BETWEEN '2026-01-01' and '2027-01-01';

--latihan: num of item range 1-3, kolom order id num item
SELECT order_id, num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
--WHERE num_of_item BETWEEN 1 and 3;
--same applies when the range of 1-3 was written with IN
WHERE num_of_item IN (1,2,3);
--coba cek dgn distinct
SELECT 
 distinct
 --order_id, 
 num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE num_of_item IN (1,2,3);

--latihan: num of item range 2-4, kolom order id num item
SELECT 
 distinct 
 --order_id, 
 num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE num_of_item NOT BETWEEN 2 and 4;

--kapan pake in atau between?
--in untuk data numerik yg sifatnya exact, diskrit, pasti ga berkoma
--between untuk data range yg sifatnya berinterval, yg datanya bakal diambil semuanya se-angka koma nya

--LIKE, NOT LIKE
--misal mau ambil product yg judul productnya ada kata white 
SELECT
 name
FROM bigquery-public-data.thelook_ecommerce.products
WHERE name LIKE'%white%';
--misal mau ambil product yg DI AWALI dgn ada kata white
SELECT
 name
FROM bigquery-public-data.thelook_ecommerce.products
WHERE name LIKE'white_%';
--misal mau ambil product yg DI AKHIRI dgn ada kata white
SELECT
 name
FROM bigquery-public-data.thelook_ecommerce.products
WHERE name LIKE'&_white';
--misal mau ambil product socks dgn ada kata white
SELECT
 category,
 name
FROM bigquery-public-data.thelook_ecommerce.products
WHERE 
 category IN ('Pants')
 and name LIKE'%black%';

-- IS NULL untuk milih data yg nilainya kosong (NULL)
-- IS NOT NULL untuk  data yg ada nilai nya 

-- WHERE NOT bisa 2 kondisi
-- NOT IN

--latihan slide 14
--Brp total jumlah order?
SELECT
 COUNT(*)
FROM bigquery-public-data.thelook_ecommerce.orders;
--Brp total item yg terjual?
SELECT
 SUM(num_of_item)
FROM bigquery-public-data.thelook_ecommerce.orders;
--












