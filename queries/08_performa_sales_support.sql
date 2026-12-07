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
