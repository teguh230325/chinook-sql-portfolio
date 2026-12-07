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
