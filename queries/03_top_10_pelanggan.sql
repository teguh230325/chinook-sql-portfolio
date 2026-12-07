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
