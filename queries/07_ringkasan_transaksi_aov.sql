-- PERTANYAAN 7: Bagaimana ringkasan transaksi dan berapa AOV?
SELECT
    COUNT(InvoiceId) AS Total_Transaksi,
    COUNT(DISTINCT CustomerId) AS Total_Pelanggan,
    ROUND(SUM(Total), 2) AS Total_Pendapatan,
    ROUND(AVG(Total), 2) AS Average_Order_Value,
    ROUND(MIN(Total), 2) AS Transaksi_Terendah,
    ROUND(MAX(Total), 2) AS Transaksi_Tertinggi
FROM invoice;
