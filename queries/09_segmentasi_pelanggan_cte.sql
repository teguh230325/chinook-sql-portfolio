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
