-- Proyek B: analisis SQL Chinook (read-only)
USE chinook;

-- VALIDASI DATABASE CHINOOK
-- Pilih database chinook terlebih dahulu di phpMyAdmin.

-- A. Daftar tabel
SHOW TABLES;

-- B. Jumlah record setiap tabel
SELECT 'album' AS Nama_Tabel, COUNT(*) AS Total_Baris FROM album
UNION ALL SELECT 'artist', COUNT(*) FROM artist
UNION ALL SELECT 'customer', COUNT(*) FROM customer
UNION ALL SELECT 'employee', COUNT(*) FROM employee
UNION ALL SELECT 'genre', COUNT(*) FROM genre
UNION ALL SELECT 'invoice', COUNT(*) FROM invoice
UNION ALL SELECT 'invoiceline', COUNT(*) FROM invoiceline
UNION ALL SELECT 'mediatype', COUNT(*) FROM mediatype
UNION ALL SELECT 'playlist', COUNT(*) FROM playlist
UNION ALL SELECT 'playlisttrack', COUNT(*) FROM playlisttrack
UNION ALL SELECT 'track', COUNT(*) FROM track
ORDER BY Nama_Tabel;

-- C. Periksa relasi Foreign Key
SELECT
    TABLE_NAME AS Nama_Tabel,
    COLUMN_NAME AS Kolom_FK,
    REFERENCED_TABLE_NAME AS Tabel_Rujukan,
    REFERENCED_COLUMN_NAME AS Kolom_Rujukan
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'chinook'
  AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME, COLUMN_NAME;

-- PERTANYAAN 1: Negara mana yang menghasilkan pendapatan tertinggi?
SELECT
    BillingCountry AS Negara,
    COUNT(InvoiceId) AS Jumlah_Transaksi,
    ROUND(SUM(Total), 2) AS Total_Pendapatan,
    ROUND(AVG(Total), 2) AS Rata_Rata_Transaksi
FROM invoice
GROUP BY BillingCountry
ORDER BY SUM(Total) DESC
LIMIT 10;

-- PERTANYAAN 2: Bagaimana tren pendapatan bulanan?
SELECT DATE_FORMAT(InvoiceDate, '%Y-%m') AS Bulan,
       COUNT(InvoiceId) AS Jumlah_Transaksi,
       ROUND(SUM(Total), 2) AS Total_Pendapatan,
       ROUND(AVG(Total), 2) AS Rata_Rata_Transaksi
FROM invoice
GROUP BY DATE_FORMAT(InvoiceDate, '%Y-%m')
ORDER BY Bulan DESC;

-- PERTANYAAN 3: Siapa 10 pelanggan dengan total pembelian tertinggi?
SELECT
    c.CustomerId AS ID_Pelanggan,
    CONCAT(c.FirstName, ' ', c.LastName) AS Nama_Pelanggan,
    c.Country AS Negara,
    COUNT(i.InvoiceId) AS Jumlah_Transaksi,
    ROUND(SUM(i.Total), 2) AS Total_Pembelian,
    ROUND(AVG(i.Total), 2) AS Rata_Rata_Pembelian
FROM customer AS c
INNER JOIN invoice AS i
    ON c.CustomerId = i.CustomerId
GROUP BY
    c.CustomerId, c.FirstName, c.LastName, c.Country
ORDER BY Total_Pembelian DESC, c.CustomerId ASC
LIMIT 10;

-- PERTANYAAN 4: Produk digital apa yang paling banyak terjual berdasarkan jumlah unit?
SELECT
    t.TrackId AS ID_Lagu,
    t.Name AS Nama_Lagu,
    ar.Name AS Nama_Artis,
    SUM(il.Quantity) AS Jumlah_Terjual,
    ROUND(SUM(il.UnitPrice * il.Quantity), 2) AS Total_Pendapatan
FROM invoiceline AS il
INNER JOIN track AS t
    ON il.TrackId = t.TrackId
INNER JOIN album AS al
    ON t.AlbumId = al.AlbumId
INNER JOIN artist AS ar
    ON al.ArtistId = ar.ArtistId
GROUP BY t.TrackId, t.Name, ar.Name
ORDER BY Jumlah_Terjual DESC, Total_Pendapatan DESC, t.TrackId ASC
LIMIT 10;

-- PERTANYAAN 5: Genre apa yang menghasilkan pendapatan tertinggi?
SELECT
    g.GenreId AS ID_Genre,
    g.Name AS Genre,
    SUM(il.Quantity) AS Jumlah_Terjual,
    ROUND(SUM(il.UnitPrice * il.Quantity), 2) AS Total_Pendapatan
FROM invoiceline AS il
INNER JOIN track AS t
    ON il.TrackId = t.TrackId
INNER JOIN genre AS g
    ON t.GenreId = g.GenreId
GROUP BY g.GenreId, g.Name
ORDER BY Total_Pendapatan DESC, g.GenreId ASC;

-- PERTANYAAN 6: Artis mana yang menghasilkan pendapatan tertinggi?
SELECT
    ar.ArtistId AS ID_Artis,
    ar.Name AS Nama_Artis,
    COUNT(DISTINCT al.AlbumId) AS Jumlah_Album_Dengan_Penjualan,
    SUM(il.Quantity) AS Jumlah_Terjual,
    ROUND(SUM(il.UnitPrice * il.Quantity), 2) AS Total_Pendapatan
FROM invoiceline AS il
INNER JOIN track AS t
    ON il.TrackId = t.TrackId
INNER JOIN album AS al
    ON t.AlbumId = al.AlbumId
INNER JOIN artist AS ar
    ON al.ArtistId = ar.ArtistId
GROUP BY ar.ArtistId, ar.Name
ORDER BY Total_Pendapatan DESC, ar.ArtistId ASC
LIMIT 10;

-- PERTANYAAN 7: Bagaimana ringkasan transaksi dan berapa AOV?
SELECT
    COUNT(InvoiceId) AS Total_Transaksi,
    COUNT(DISTINCT CustomerId) AS Total_Pelanggan,
    ROUND(SUM(Total), 2) AS Total_Pendapatan,
    ROUND(AVG(Total), 2) AS Average_Order_Value,
    ROUND(MIN(Total), 2) AS Transaksi_Terendah,
    ROUND(MAX(Total), 2) AS Transaksi_Tertinggi
FROM invoice;

-- PERTANYAAN 8: Bagaimana performa transaksi Sales Support Agent?
SELECT
    e.EmployeeId AS ID_Karyawan,
    CONCAT(e.FirstName, ' ', e.LastName) AS Nama_Karyawan,
    e.Title AS Jabatan,
    COUNT(DISTINCT c.CustomerId) AS Jumlah_Pelanggan,
    COUNT(i.InvoiceId) AS Jumlah_Transaksi,
    ROUND(COALESCE(SUM(i.Total), 0), 2) AS Total_Pendapatan,
    ROUND(COALESCE(AVG(i.Total), 0), 2) AS Rata_Rata_Transaksi
FROM employee AS e
LEFT JOIN customer AS c
    ON e.EmployeeId = c.SupportRepId
LEFT JOIN invoice AS i
    ON c.CustomerId = i.CustomerId
WHERE e.Title = 'Sales Support Agent'
GROUP BY e.EmployeeId, e.FirstName, e.LastName, e.Title
ORDER BY Total_Pendapatan DESC;

-- PERTANYAAN 9: Bagaimana segmentasi pelanggan berdasarkan tingkat pengeluaran?
-- NTILE(3) membagi pelanggan menjadi tiga kelompok berdasarkan urutan total pembelian.
WITH customer_summary AS (
    SELECT
        c.CustomerId,
        CONCAT(c.FirstName, ' ', c.LastName) AS Nama_Pelanggan,
        COUNT(i.InvoiceId) AS Jumlah_Transaksi,
        ROUND(COALESCE(SUM(i.Total), 0), 2) AS Total_Pembelian
    FROM customer AS c
    LEFT JOIN invoice AS i
        ON c.CustomerId = i.CustomerId
    GROUP BY c.CustomerId, c.FirstName, c.LastName
),
customer_segments AS (
    SELECT
        CustomerId,
        Nama_Pelanggan,
        Jumlah_Transaksi,
        Total_Pembelian,
        NTILE(3) OVER (
            ORDER BY Total_Pembelian DESC, CustomerId ASC
        ) AS Segment_Number
    FROM customer_summary
)
SELECT
    CASE
        WHEN Segment_Number = 1 THEN 'High Value'
        WHEN Segment_Number = 2 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Segment_Pelanggan,
    COUNT(*) AS Jumlah_Pelanggan,
    SUM(Jumlah_Transaksi) AS Total_Transaksi,
    ROUND(SUM(Total_Pembelian), 2) AS Total_Pendapatan,
    ROUND(AVG(Total_Pembelian), 2) AS Rata_Rata_Pembelian
FROM customer_segments
GROUP BY Segment_Number
ORDER BY Segment_Number;
