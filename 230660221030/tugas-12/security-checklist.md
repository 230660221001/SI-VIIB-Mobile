
# Security Checklist PustakaKu

## 1. Tujuan

Checklist ini digunakan untuk mengevaluasi penerapan validasi dan keamanan praktis pada aplikasi PustakaKu dalam rangka memenuhi Tugas 12.

## 2. Daftar Pemeriksaan Keamanan

| No. | Pemeriksaan | Status | Bukti |
|---|---|---|---|
| 1 | Input wajib diisi telah divalidasi | Selesai | Validator pada `lib/crud-lokal.dart` |
| 2 | Format dan panjang input telah diperiksa | Selesai | Validasi judul, penulis, deskripsi, dan stok pada `lib/crud-lokal.dart` |
| 3 | HTTPS digunakan untuk pengiriman data sensitif | Belum | Pengelolaan data buku masih menggunakan penyimpanan lokal |
| 4 | Token tidak disimpan langsung di source code | Sebagian | Belum menggunakan token autentikasi |
| 5 | Token tidak ditampilkan dalam log | Sebagian | Belum menggunakan token autentikasi |
| 6 | Token dihapus saat logout | Belum | Fitur login dan logout belum diterapkan |
| 7 | Izin akses sesuai dengan fitur yang digunakan | Selesai | Pemilihan foto menggunakan file picker browser |
| 8 | Pembatalan atau penolakan izin ditangani | Selesai | Pemilihan foto yang dibatalkan tidak melanjutkan penyimpanan |
| 9 | Pesan kesalahan tidak membocorkan informasi sensitif | Sebagian | Pesan validasi menggunakan informasi yang sesuai, tetapi penanganan error teknis masih perlu diperiksa |
| 10 | Dependensi dan keterbatasan keamanan didokumentasikan | Selesai | `README.md` dan dokumentasi Tugas 12 |

## 3. Catatan Keamanan

Aplikasi PustakaKu menggunakan penyimpanan lokal melalui IndexedDB sehingga belum menerapkan autentikasi pengguna, token, dan komunikasi backend untuk pengelolaan data buku.

Pemilihan foto dilakukan melalui file picker pada browser. Aplikasi juga menangani kondisi ketika pengguna membatalkan pemilihan foto.

## 4. Kesimpulan

Penerapan keamanan pada aplikasi PustakaKu telah mencakup validasi input dan penanganan akses pemilihan foto. Namun, beberapa aspek seperti autentikasi, pengelolaan token, validasi server, dan penggunaan HTTPS untuk komunikasi backend belum diterapkan karena aplikasi masih menggunakan penyimpanan lokal.
