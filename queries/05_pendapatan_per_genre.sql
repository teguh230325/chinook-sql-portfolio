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
