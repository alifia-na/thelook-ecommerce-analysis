SELECT
 order_id,
 status,
CASE
 WHEN status = 'Compelete' THEN 'Selesai'
 WHEN status = 'Shipped' THEN 'Dikirim'
 WHEN status = 'Processing' THEN 'Diproses'
 WHEN status = 'Cancelled' THEN 'Dibatalkan'
 WHEN status = 'Returned' THEN 'Dikembalikan'
 ELSE 'Status Lain'
END AS status_category
FROM bigquery-public-data.thelook_ecommerce.orders
LIMIT 10;

SELECT
 order_id,
 status,
CASE
 WHEN status = 'Compelete' THEN 'Selesai'
 WHEN status = 'Shipped' THEN 'Dikirim'
 ELSE 'Status Lain'
END AS status_category
FROM bigquery-public-data.thelook_ecommerce.orders
LIMIT 10;

SELECT
 DISTINCT
 status,
CASE
 WHEN status = 'Complete' THEN 'Selesai'
 WHEN status = 'Shipped' THEN 'Dikirim'
 --WHEN status = 'Processing' THEN 'Diproses'
 --WHEN status = 'Cancelled' THEN 'Dibatalkan'
 --WHEN status = 'Returned' THEN 'Dikembalikan'
 ELSE 'Status Lain'
END AS status_category
FROM bigquery-public-data.thelook_ecommerce.orders
LIMIT 10;

SELECT
 order_id,
 num_of_item,
CASE
 WHEN num_of_item <= 2 THEN 'Sedikit'
 WHEN num_of_item <= 4 THEN 'Sedang'
 ELSE 'Banyak'
END AS item_category
FROM bigquery-public-data.thelook_ecommerce.orders
LIMIT 10;

--integer (angka) gaperlu pake petik, string (jenis atau kategori)perlu pake petik

SELECT
 DISTINCT
 --order_id,
 status,
 num_of_item,
CASE
 WHEN status = 'Complete'
  AND num_of_item >= 3 THEN 'Complete - Banyak Item'
 WHEN status = 'Complete'
  THEN 'Complete - Sedikit Item'
 ELSE 'Status Lain'
END AS order_category
FROM bigquery-public-data.thelook_ecommerce.orders
--LIMIT 10;

SELECT
 order_id,
 --DISTINCT
 status,
CASE
 WHEN status = 'Complete'
   OR status = 'Shipped'
  THEN 'Order Selesai / Dikirim'
 WHEN status = 'Cancelled'
   OR status = 'Returned'
  THEN 'Order Bermasalah'
 ELSE 'Dalam Proses'
END AS order_category
FROM bigquery-public-data.thelook_ecommerce.orders
--LIMIT 10;

--CASE WHEN dan JOIN (menggabungkan dua data kategori)
--pakai key join (apa penyambung dari dua data ketegori tsb)
--contoh inner join pake ON  = , alfabet o dan u adalah alias, bisa bebas
SELECT
 o.order_id,
 o.status,
 o.created_at,
 u.first_name,
 u.last_name
FROM bigquery-public-data.thelook_ecommerce.orders o
INNER JOIN bigquery-public-data.thelook_ecommerce.users u
  ON o.user_id=u.id;























