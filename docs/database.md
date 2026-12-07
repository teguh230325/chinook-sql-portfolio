# Struktur basis data Chinook
## Tabel dan record
| Tabel | Record | Fungsi |
|---|---:|---|
| album | 347 | Katalog album; penghubung artis dan track |
| artist | 275 | Katalog artis/kreator |
| customer | 59 | Pelanggan dan staf pendukung yang ditugaskan |
| employee | 8 | Staf dan struktur pelaporan |
| genre | 25 | Kategori genre |
| invoice | 412 | Header transaksi; tanggal dan nilai transaksi |
| invoiceline | 2,240 | Detail transaksi; produk, harga, jumlah |
| mediatype | 5 | Format media |
| playlist | 18 | Daftar putar |
| playlisttrack | 8,715 | Tabel penghubung playlist dan track |
| track | 3,503 | Katalog produk digital |

Total 15.607 record (penjumlahan tabel; bukan jumlah transaksi).
## Foreign key
| Tabel | Kolom FK | Tabel tujuan | Kolom tujuan |
|---|---|---|---|
| album | ArtistId | artist | ArtistId |
| customer | SupportRepId | employee | EmployeeId |
| employee | ReportsTo | employee | EmployeeId |
| invoice | CustomerId | customer | CustomerId |
| invoiceline | InvoiceId | invoice | InvoiceId |
| invoiceline | TrackId | track | TrackId |
| playlisttrack | PlaylistId | playlist | PlaylistId |
| playlisttrack | TrackId | track | TrackId |
| track | AlbumId | album | AlbumId |
| track | GenreId | genre | GenreId |
| track | MediaTypeId | mediatype | MediaTypeId |

## ERD
```mermaid
erDiagram
    ARTIST ||--o{ ALBUM : has
    ALBUM o|--o{ TRACK : contains
    GENRE o|--o{ TRACK : classifies
    MEDIATYPE ||--o{ TRACK : defines
    CUSTOMER ||--o{ INVOICE : makes
    EMPLOYEE o|--o{ CUSTOMER : supports
    EMPLOYEE o|--o{ EMPLOYEE : supervises
    INVOICE ||--o{ INVOICELINE : contains
    TRACK ||--o{ INVOICELINE : sold_as
    PLAYLIST ||--o{ PLAYLISTTRACK : contains
    TRACK ||--o{ PLAYLISTTRACK : included_in
```

## Variabel penting
| Kolom | Makna |
|---|---|
| invoice.InvoiceId | ID unik transaksi |
| invoice.CustomerId | ID pelanggan yang melakukan transaksi |
| invoice.InvoiceDate | Tanggal transaksi |
| invoice.BillingCountry | Negara penagihan |
| invoice.Total | Total nilai invoice |
| invoiceline.InvoiceLineId | ID detail invoice |
| invoiceline.InvoiceId | Referensi invoice |
| invoiceline.TrackId | Referensi produk |
| invoiceline.UnitPrice | Harga satuan pada transaksi |
| invoiceline.Quantity | Kuantitas pada detail invoice |
| track.TrackId, Name | ID dan nama produk digital |
| track.AlbumId, GenreId, MediaTypeId | Referensi album, genre, dan format |
| album.AlbumId, ArtistId | ID album dan referensi artis |
| artist.ArtistId, Name | ID dan nama artis/kreator |
| genre.GenreId, Name | ID dan nama genre |
| customer.CustomerId, FirstName, LastName, Country | ID, nama contoh fiktif, dan negara pelanggan |
| customer.SupportRepId | Referensi staf yang ditugaskan |
| employee.EmployeeId, Title | ID staf dan jabatan |
| employee.ReportsTo | Referensi atasan |

Catatan: nullable FK ditampilkan sebagai opsional pada diagram. Kolom kontak tidak diperlukan untuk analisis.
