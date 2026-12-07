# Chinook | Business Data Analysis Using SQL

Proyek B – portofolio Data Analyst. Studi kasus analisis penjualan media digital menggunakan MySQL/MariaDB (phpMyAdmin). Tujuannya menjawab sembilan pertanyaan bisnis dengan query yang dapat direproduksi, bukan menyimpulkan kondisi perusahaan nyata.

## Ringkasan hasil

| Metrik | Nilai |
|---|---:|
| Periode transaksi | 1 Jan 2021 – 22 Des 2025 |
| Tabel / relasi foreign key | 11 / 11 |
| Record seluruh tabel | 15.607 |
| Detail transaksi | 2.240 |
| Pelanggan yang bertransaksi | 59 |
| Invoice | 412 |
| Total pendapatan | 2.328,60 |
| Average Order Value | 5,65 |

![Tren pendapatan bulanan](visualizations/02.png)

## Pertanyaan bisnis dan hasil

| No. | Analisis | Temuan utama |
|---:|---|---|
| 1 | [Pendapatan berdasarkan negara](queries/01_pendapatan_per_negara.sql) | USA: 523,06 dari 91 transaksi. |
| 2 | [Tren pendapatan bulanan](queries/02_tren_pendapatan_bulanan.sql) | Januari 2022: 52,62; November 2023: 23,76. |
| 3 | [Sepuluh pelanggan dengan total pembelian tertinggi](queries/03_top_10_pelanggan.sql) | Pelanggan ID 6: 49,62; top 10: 451,20. |
| 4 | [Sepuluh produk digital dengan jumlah penjualan tertinggi](queries/04_top_10_lagu.sql) | 256 produk sama-sama terjual 2 unit (maksimum). |
| 5 | [Pendapatan berdasarkan genre](queries/05_pendapatan_per_genre.sql) | Rock: 826,65 dari 835 unit. |
| 6 | [Pendapatan berdasarkan artis atau kreator](queries/06_pendapatan_per_artis.sql) | Iron Maiden: 138,60 dari 140 unit. |
| 7 | [Ringkasan transaksi dan Average Order Value](queries/07_ringkasan_transaksi_aov.sql) | 412 transaksi, 59 pelanggan, AOV 5,65. |
| 8 | [Distribusi transaksi berdasarkan Sales Support Agent](queries/08_performa_sales_support.sql) | Staf ID 3: 833,04 dari 146 transaksi. |
| 9 | [Segmentasi pelanggan menggunakan CTE](queries/09_segmentasi_pelanggan_cte.sql) | High 852,40; Medium 762,40; Low 713,80. |

## Baca dokumentasi

- [Laporan PDF publik](docs/laporan_proyek_b.pdf)
- [Interpretasi, insight, dan rekomendasi per pertanyaan](docs/hasil_analisis.md)
- [Struktur, kamus data, dan ERD](docs/database.md)
- [Workbook Excel](results/hasil_analisis_chinook.xlsx) dan CSV hasil setiap query dalam folder `results/`
- [Kode SQL gabungan](queries/semua_query_proyek_b.sql)
- [Bukti eksekusi phpMyAdmin](screenshots/README.md)
- [Metode validasi](docs/validasi.md)
- [Halaman portofolio](index.html)
- [Naskah presentasi 5 menit](presentation/naskah_presentasi.md) dan [slide PowerPoint](presentation/presentasi_proyek_b.pptx)

## Dataset dan lisensi

Sumber: [Chinook Database – Luis Rocha](https://github.com/lerocha/chinook-database), lisensi MIT, [teks lisensi asli](database/LICENSE.md). Data transaksi merupakan data contoh yang dibuat untuk pembelajaran; versi ekspor lokal yang dipakai memiliki rentang 2021–2025. Tidak ada simbol mata uang karena tidak ditegaskan pada file ekspor.

`database/chinook_public.sql` adalah salinan dari ekspor lokal yang dianalisis. Kolom kontak, alamat penagihan, tanggal lahir dan tanggal bergabung yang tidak digunakan dikosongkan sebelum publikasi. Nama contoh fiktif Chinook dan ID dipertahankan karena digunakan oleh query. Seluruh 11 tabel, 15.607 record, relasi, serta hasil sembilan query tetap sama. Jangan mempublikasikan file ekspor asli atau laporan dengan NIM. Lisensi MIT sumber berlaku untuk dataset Chinook; dokumentasi mahasiswa terpisah dari lisensi dataset.

## Reproduksi analisis (MySQL 8+ / MariaDB 10.2+)

1. Unduh repository (Code → Download ZIP) lalu ekstrak.
2. Jalankan MySQL/MariaDB. Buka phpMyAdmin, buat database kosong `chinook` (utf8mb4). Jika database tersebut telah berisi data penting, gunakan instalasi terpisah atau nama lain dan sesuaikan `USE` / nama schema di query validasi.
3. Pilih database kosong, klik Import dan unggah `database/chinook_public.sql`. File ini memuat struktur, data, indeks, dan foreign key. Jangan mengimpor ke database berisi data yang ingin dipertahankan.
4. Jalankan `queries/00_validasi_database.sql` pada tab SQL.
5. Jalankan query 01–09 satu per satu (atau file gabungan melalui tab SQL). Semua query analisis hanya membaca data.
6. Bandingkan hasil dengan file CSV dan workbook; hasil query bulanan disajikan dari bulan terbaru ke terlama, grafik secara kronologis.

## Metode dan batasan

Pendapatan invoice = `invoice.Total`. Pendapatan produk = `invoiceline.UnitPrice * invoiceline.Quantity`. AOV = total pendapatan / jumlah transaksi. Segmentasi = peringkat total pembelian dengan CTE dan `NTILE(3)`. Data tidak memuat biaya/margin, promosi, dan stok. Pendapatan yang dikaitkan ke sales support tidak mengukur keseluruhan produktivitas. Nilai seri pada produk diperingkat menggunakan pendapatan dan ID.

## Penggunaan AI

AI membantu menyusun query, menguji ulang hasil dari ekspor lokal, membuat visualisasi, dan menyusun draf dokumentasi. Mahasiswa mengimpor basis data, menjalankan query di phpMyAdmin, dan menyediakan bukti hasil. Mahasiswa memeriksa dan memahami isi akhir sebelum presentasi.
