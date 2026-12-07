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
