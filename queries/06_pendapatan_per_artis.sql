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
