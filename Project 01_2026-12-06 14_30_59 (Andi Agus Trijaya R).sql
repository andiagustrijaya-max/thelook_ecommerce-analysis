-- 1. Analisis Produk
Tim Product ingin mengetahui karakteristik produk yang dijual. Tampilkan nama produk,
kategori, department, merek, dan harga retail dari tabel products. Batasi hasil menjadi 20
produk pertama.
Materi: SELECT, FROM, LIMIT
--

SELECT
name,
category,
department,
brand,
retail_price,
FROM bigquery-public-data.thelook_ecommerce.products
limit 20

-- 2. Identifikasi Produk Premium
Tim Marketing ingin menyiapkan kampanye untuk produk premium. Cari produk dengan
retail_price di atas 100. Tampilkan nama produk, kategori, merek, dan harga retail, lalu
urutkan dari harga tertinggi ke terendah.
Materi: WHERE, ORDER BY, DESC
--
SELECT
name,
category,
brand,
retail_price,
FROM bigquery-public-data.thelook_ecommerce.products
where retail_price > 100
order by retail_price desc

-- 3. Evaluasi Kategori Produk
Tim Product ingin mengetahui kategori dengan jumlah produk terbanyak. Hitung jumlah
produk pada setiap kategori dari tabel products, lalu urutkan hasil dari jumlah produk
terbesar.
Materi: COUNT, GROUP BY, ORDER BY
---
SELECT status, SUM(num_of_item) AS total_terjual
FROM bigquery-public-data.thelook_ecommerce.orders
GROUP BY status
ORDER BY total_terjual DESC

-- 4. Mengenal Pelanggan dan Pesanan
Tim CRM ingin melihat pelanggan yang melakukan pemesanan. Gabungkan tabel users dan
orders untuk menampilkan ID pesanan, status pesanan, tanggal pesanan dibuat, serta nama
depan dan nama belakang pelanggan.
Materi: INNER JOIN, ON, alias tabel
--
SELECT
o.user_id AS id_number ,
o.status , o.gender ,
u.first_name , u.last_name , u.first_name || ' ' || u.last_name AS full_name,
u.country
FROM bigquery-public-data.thelook_ecommerce.orders o
INNER JOIN bigquery-public-data.thelook_ecommerce.users u
ON o.user_id = u.id

---
5. Analisis Penjualan per Kategori
Manajer bisnis ingin mengetahui kategori produk dengan nilai penjualan terbesar. Gabungkan
tabel order_items dan products, lalu hitung total nilai penjualan berdasarkan kategori.
Tampilkan kategori dan total penjualan, kemudian urutkan dari nilai terbesar. Gunakan
order_items.sale_price sebagai nilai transaksi per item.
Materi: JOIN, SUM, GROUP BY, ORDER BY
---

SELECT p.category,
SUM(oi.sale_price) AS total_penjualan
FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi
JOIN `bigquery-public-data.thelook_ecommerce.products` AS p
ON oi.product_id = p.id
GROUP BY p.category
ORDER BY total_penjualan DESC;

