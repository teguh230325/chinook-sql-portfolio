-- PERTANYAAN 2: Bagaimana tren pendapatan bulanan?
SELECT DATE_FORMAT(InvoiceDate, '%Y-%m') AS Bulan,
       COUNT(InvoiceId) AS Jumlah_Transaksi,
       ROUND(SUM(Total), 2) AS Total_Pendapatan,
       ROUND(AVG(Total), 2) AS Rata_Rata_Transaksi
FROM invoice
GROUP BY DATE_FORMAT(InvoiceDate, '%Y-%m')
ORDER BY Bulan DESC;
