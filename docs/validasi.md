# Validasi dan reproduksibilitas

- Sumber analisis: ekspor `chinook.sql` mahasiswa dari phpMyAdmin (MariaDB 10.4.32). Bukti eksekusi pada folder `screenshots/` berasal dari mahasiswa.
- Pemeriksaan ulang dilakukan pada salinan SQLite in-memory dari dump SQL yang sama; fungsi `DATE_FORMAT` dan `CONCAT` disesuaikan secara ekuivalen. Ini bukan klaim eksekusi ulang di server MySQL. Sembilan query berhasil dijalankan mahasiswa di phpMyAdmin.
- 11 tabel, 15.607 record dan 11 foreign key. 412 invoice, 59 pelanggan, 2.240 detail invoice. Total invoice 2.328,60.
- 412 invoice dibandingkan dengan penjumlahan harga satuan × kuantitas pada detail; tidak terdapat selisih dalam satuan sen.
- Jumlah record hasil: Q1 10, Q2 60, Q3 10, Q4 10, Q5 24, Q6 10, Q7 1, Q8 3, Q9 3.
- Total Q2, Q5, Q7, Q8, Q9 konsisten sebesar 2.328,60; Q2 dan Q8 serta Q9 mencakup 412 invoice. Top 10 pelanggan 451,20, top 10 produk 35,80, top 10 artis 721,38. Q5 memuat hanya genre dengan transaksi.
- Q2 diselaraskan dengan screenshot: empat kolom dan urutan bulan menurun. Q4 menggunakan istilah produk digital karena terdapat video. Q5 menambahkan pengurut ID genre untuk nilai seri; Q6 memperjelas alias album. Angka hasil tetap sama. SQL gabungan menggunakan pemisah baris normal, bukan karakter literal \n.
- Salinan publik mengosongkan kolom nonanalitis yang berpotensi menyerupai data kontak. Kesembilan hasil diperiksa sebelum dan sesudah perubahan dengan salinan SQLite; hasil sama persis. Tidak ada password atau API key yang ditambahkan. Nama pelanggan/karyawan adalah nama contoh fiktif menurut dokumentasi sumber.
- Grafik dan CSV berasal dari hasil pemeriksaan ulang, bukan screenshot buatan. Screenshot publik dipotong pada area yang tidak relevan bila diperlukan. Bukti bulanan mencakup kode SQL dan 3 bagian tabel; bukti genre terpotong di bagian bawah, tetapi CSV memuat semua 24 genre.
