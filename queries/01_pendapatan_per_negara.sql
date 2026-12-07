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
