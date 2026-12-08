# Naskah presentasi 5 menit

**0:00–0:40 | Pembukaan**
Saya mengambil Proyek B, yaitu analisis SQL menggunakan database Chinook. Tujuan saya memahami transaksi toko media digital dan menjawab sembilan pertanyaan bisnis berdasarkan data, bukan asumsi.

**0:40–1:20 | Dataset dan metode**
Database berisi 11 tabel dengan total 15.607 record serta 11 foreign key. Data transaksi mencakup Januari 2021 sampai Desember 2025. Saya menggunakan MySQL melalui phpMyAdmin, JOIN, GROUP BY, agregasi, CTE dan NTILE.

**1:20–2:25 | Penjualan dan pasar**
Terdapat 412 invoice dari 59 pelanggan dengan pendapatan 2.328,60 dan AOV 5,65. USA menghasilkan 523,06, tertinggi dari seluruh negara penagihan. Januari 2022 adalah bulan dengan pendapatan tertinggi (52,62), dan November 2023 terendah (23,76). Rock merupakan genre utama dengan pendapatan 826,65.

**2:25–3:25 | Pelanggan, katalog, dan sales support**
Sepuluh pelanggan teratas menghasilkan 451,20. Produk digital memiliki banyak nilai seri: 256 produk masing-masing terjual dua unit. Iron Maiden menghasilkan 138,60. Staf sales support dengan nilai transaksi pelanggan terbesar adalah Jane Peacock (833,04). Namun, angka tersebut bukan ukuran lengkap produktivitas staf.

**3:25–4:15 | Segmentasi**
CTE merangkum nilai pembelian setiap pelanggan, kemudian NTILE(3) membagi 59 pelanggan menjadi kelompok 20, 20 dan 19 anggota berdasarkan urutan belanja. Kontribusi ketiga segmen relatif merata. Segmentasi ini dapat menjadi dasar evaluasi program retensi, tetapi belum mengukur loyalitas.

**4:15–5:00 | Rekomendasi dan refleksi**
Saya merekomendasikan evaluasi pasar utama, katalog genre populer, dan program retensi berdasarkan data. Chinook adalah dataset contoh, sehingga hasil tidak bisa menyimpulkan keuntungan perusahaan nyata. Proyek ini membantu saya memahami relasi tabel, agregasi dan pentingnya memeriksa konsistensi angka. Saya mengimpor database, menjalankan query, dan mendokumentasikan hasil; AI membantu penyusunan dan pemeriksaan dokumentasi. Terima kasih.

## Tanya jawab

- Mengapa Chinook? Dataset relasional publik, memiliki 11 tabel dan hubungan yang relevan dengan analisis transaksi.
- Apa perbedaan invoice dan invoiceline? Invoice adalah header satu transaksi; invoiceline adalah rincian produk dalam transaksi. JOIN keduanya dapat menggandakan header, sehingga total invoice tidak boleh dijumlahkan langsung setelah JOIN tanpa kontrol.
- Apa fungsi CTE? Menamai hasil antara dalam satu query agar tahap ringkasan dan segmentasi mudah dipahami.
- Mengapa NTILE(3)? Untuk membagi pelanggan berdasarkan peringkat menjadi tiga kelompok hampir sama banyak, bukan menentukan batas nominal tetap.
- Apa keterbatasannya? Data contoh tanpa biaya, margin, stok, maupun promosi, sehingga tidak membuktikan profitabilitas atau kausalitas.
- Apakah hasil benar-benar dijalankan? Query dijalankan mahasiswa di phpMyAdmin; hasil dan screenshot tersedia. Pemeriksaan ulang dilakukan dari ekspor lokal dengan salinan relasional SQLite.
