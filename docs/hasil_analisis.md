# Laporan ringkas analisis SQL Chinook

Studi kasus penjualan toko media digital, periode 2021–2025.

## Hasil dan rekomendasi

### 1. Pendapatan berdasarkan negara

**Pertanyaan bisnis:** Negara penagihan mana yang menghasilkan total pendapatan tertinggi?

**Interpretasi:** USA menghasilkan pendapatan terbesar, yaitu 523,06 dari 91 transaksi (22,46% dari pendapatan keseluruhan). Canada berada di posisi kedua dengan 303,96 dari 56 transaksi. USA memiliki volume transaksi terbesar, sedangkan Chile, dengan tujuh transaksi, mencatat rata-rata nilai transaksi 6,66 yang lebih tinggi daripada USA (5,75).

**Rekomendasi:** Prioritaskan evaluasi pasar dengan kontribusi tinggi dan pelajari peluang peningkatan nilai transaksi di pasar kecil. Biaya pemasaran dan margin tidak tersedia, sehingga profitabilitas tiap negara belum dapat dinilai.

[Query SQL](../queries/01_pendapatan_per_negara.sql) · [Hasil CSV](../results/01_pendapatan_per_negara.csv)

![Visualisasi analisis 1](../visualizations/01.png)

### 2. Tren pendapatan bulanan

**Pertanyaan bisnis:** Bagaimana perkembangan pendapatan bulanan selama periode pengamatan?

**Interpretasi:** Selama Januari 2021–Desember 2025 terdapat 60 bulan pengamatan, dengan pendapatan 2.328,60 dari 412 transaksi. Januari 2022 menghasilkan pendapatan tertinggi (52,62), sedangkan November 2023 terendah (23,76). Rata-rata pendapatan bulanan sebesar 38,81. Sebagian besar bulan mencatat tujuh transaksi; September 2024 memiliki rata-rata nilai transaksi tertinggi (7,79).

**Rekomendasi:** Telusuri periode dengan pendapatan tinggi dan rendah, serta nilai transaksi rata-rata sebagai dasar evaluasi. Penyebab perubahan tidak dapat dipastikan karena informasi promosi dan faktor eksternal tidak tersedia.

[Query SQL](../queries/02_tren_pendapatan_bulanan.sql) · [Hasil CSV](../results/02_tren_pendapatan_bulanan.csv)

![Visualisasi analisis 2](../visualizations/02.png)

### 3. Sepuluh pelanggan dengan total pembelian tertinggi

**Pertanyaan bisnis:** Siapa sepuluh pelanggan dengan total pembelian tertinggi?

**Interpretasi:** Helena Holý memiliki nilai pembelian tertinggi (49,62 dari tujuh transaksi). Sepuluh pelanggan teratas berkontribusi 451,20 atau 19,38% dari pendapatan keseluruhan. Mereka memiliki jumlah transaksi yang sama; perbedaan nilai belanja berasal dari nilai rata-rata pembelian. Nama pelanggan adalah nama contoh fiktif dari Chinook.

**Rekomendasi:** Gunakan nilai pembelian sebagai salah satu dasar untuk merancang program retensi dan loyalitas. Penggunaan data pelanggan dalam penerapan nyata harus memperhatikan persetujuan dan privasi.

[Query SQL](../queries/03_top_10_pelanggan.sql) · [Hasil CSV](../results/03_top_10_pelanggan.csv)

### 4. Sepuluh produk digital dengan jumlah penjualan tertinggi

**Pertanyaan bisnis:** Produk digital apa yang memiliki jumlah unit penjualan tertinggi?

**Interpretasi:** Jumlah maksimum per produk adalah dua unit; 256 track memiliki penjualan tersebut. Sepuluh produk dalam hasil query terjual 20 unit dengan pendapatan 35,80. Delapan produk teratas masing-masing menghasilkan 3,98, sedangkan dua lainnya 1,98. Katalog Chinook juga memuat video dan serial televisi, sehingga istilah produk digital lebih tepat daripada lagu.

**Rekomendasi:** Pelajari produk dengan volume dan nilai penjualan tinggi untuk rekomendasi silang atau bundling. Karena terdapat banyak nilai seri, daftar ini bukan sepuluh produk yang unggul secara mutlak; pemeringkatan lanjutan menggunakan pendapatan dan ID.

[Query SQL](../queries/04_top_10_lagu.sql) · [Hasil CSV](../results/04_top_10_lagu.csv)

### 5. Pendapatan berdasarkan genre

**Pertanyaan bisnis:** Genre apa yang menghasilkan total pendapatan tertinggi?

**Interpretasi:** Rock mencatat 835 unit dengan pendapatan 826,65 (35,50% dari seluruh pendapatan). Empat genre utama, yaitu Rock, Latin, Metal, dan Alternative & Punk, menghasilkan 1.711,71 (73,51%). TV Shows menghasilkan 93,53 dari 47 unit, melebihi Jazz (79,20 dari 80 unit), yang menunjukkan peran harga satuan. Query menghasilkan 24 genre yang memiliki penjualan dari 25 genre dalam katalog.

**Rekomendasi:** Pertimbangkan prioritas promosi genre yang berkontribusi besar, tanpa mengabaikan variasi katalog. Periksa potensi genre dengan penjualan rendah melalui analisis lanjutan.

[Query SQL](../queries/05_pendapatan_per_genre.sql) · [Hasil CSV](../results/05_pendapatan_per_genre.csv)

![Visualisasi analisis 5](../visualizations/05.png)

### 6. Pendapatan berdasarkan artis atau kreator

**Pertanyaan bisnis:** Artis atau kreator mana yang menghasilkan total pendapatan tertinggi?

**Interpretasi:** Iron Maiden menempati posisi pertama dengan 138,60 dari 140 unit, yang tersebar pada 21 album berbeda. Sepuluh artis atau kreator teratas menyumbang 721,38 (30,98% dari pendapatan keseluruhan). Lost berada pada posisi kelima meski hanya 41 unit karena harga produk lebih tinggi. Kolom jumlah album menghitung album berbeda yang memiliki track terjual, bukan jumlah album utuh yang dibeli.

**Rekomendasi:** Gunakan artis dengan kontribusi tinggi sebagai dasar evaluasi penempatan katalog, rekomendasi album, dan penawaran produk sejenis.

[Query SQL](../queries/06_pendapatan_per_artis.sql) · [Hasil CSV](../results/06_pendapatan_per_artis.csv)

![Visualisasi analisis 6](../visualizations/06.png)

### 7. Ringkasan transaksi dan Average Order Value

**Pertanyaan bisnis:** Bagaimana ringkasan transaksi dan berapa nilai Average Order Value (AOV)?

**Interpretasi:** Terdapat 412 transaksi dari 59 pelanggan dengan total pendapatan 2.328,60. AOV sebesar 5,65 diperoleh dari total pendapatan dibagi jumlah transaksi. Nilai transaksi terendah 0,99 dan tertinggi 25,86, sehingga terdapat variasi nilai pembelian.

**Rekomendasi:** Gunakan AOV sebagai indikator dasar saat menguji strategi bundling atau rekomendasi tambahan. Efektivitas strategi perlu diukur dalam data periode berikutnya.

[Query SQL](../queries/07_ringkasan_transaksi_aov.sql) · [Hasil CSV](../results/07_ringkasan_transaksi_aov.csv)

### 8. Distribusi transaksi berdasarkan Sales Support Agent

**Pertanyaan bisnis:** Bagaimana distribusi nilai transaksi berdasarkan Sales Support Agent?

**Interpretasi:** Jane Peacock menangani 21 pelanggan dengan 146 transaksi senilai 833,04. Steve Johnson memiliki rata-rata nilai transaksi tertinggi (5,72), sedikit di atas Jane (5,71). Seluruh staf mencakup 59 pelanggan dan 412 transaksi. Pendapatan diatribusikan melalui SupportRepId, bukan bukti bahwa staf secara langsung menyebabkan penjualan.

**Rekomendasi:** Tinjau distribusi pelanggan dan transaksi, serta evaluasi praktik pelayanan dengan indikator tambahan. Pendapatan pelanggan bukan ukuran lengkap kinerja pegawai.

[Query SQL](../queries/08_performa_sales_support.sql) · [Hasil CSV](../results/08_performa_sales_support.csv)

![Visualisasi analisis 8](../visualizations/08.png)

### 9. Segmentasi pelanggan menggunakan CTE

**Pertanyaan bisnis:** Bagaimana pelanggan dikelompokkan menjadi tiga segmen berdasarkan peringkat total pembelian?

**Interpretasi:** CTE menghitung ringkasan pembelian per pelanggan; NTILE(3) membagi 59 pelanggan menjadi kelompok High Value (20), Medium Value (20), dan Low Value (19). Kontribusi pendapatan masing-masing sebesar 36,61%, 32,74%, dan 30,65%. Selisih rata-rata total pembelian per pelanggan relatif kecil. Nilai pembelian yang sama dapat terpisah antarsegmen karena ID pelanggan menjadi pengurut tambahan.

**Rekomendasi:** Pertimbangkan pendekatan retensi untuk kelompok High Value serta rekomendasi produk untuk kelompok lain. Segmentasi ini bersifat relatif terhadap dataset, bukan ukuran loyalitas atau batas nominal tetap.

[Query SQL](../queries/09_segmentasi_pelanggan_cte.sql) · [Hasil CSV](../results/09_segmentasi_pelanggan_cte.csv)

![Visualisasi analisis 9](../visualizations/09.png)

## Keterbatasan

Chinook adalah database contoh, bukan perusahaan nyata. Tidak tersedia margin, biaya, stok, promosi, atau indikator kinerja staf lain. Rekomendasi merupakan usulan yang perlu diuji.

## Penggunaan AI

AI membantu merancang query, memeriksa ulang hasil, menyusun draf narasi, dan membuat grafik. Mahasiswa mengimpor database, menjalankan query di phpMyAdmin, dan menyediakan bukti hasil. Mahasiswa bertanggung jawab memeriksa dan memahami isi akhir.
