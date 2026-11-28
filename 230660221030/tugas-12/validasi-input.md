
# Dokumentasi Validasi Input PustakaKu

## 1. Tujuan

Validasi input diterapkan untuk memastikan data buku yang dimasukkan oleh admin sesuai dengan ketentuan sebelum disimpan ke dalam aplikasi PustakaKu.

## 2. Aturan Validasi Input

| No. | Input | Aturan Validasi Client | Pemeriksaan Server | Pesan Kesalahan |
|---|---|---|---|---|
| 1 | Judul buku | Wajib diisi dan maksimal 100 karakter | Belum diterapkan karena data disimpan secara lokal | Judul buku harus diisi / Judul buku maksimal 100 karakter |
| 2 | Nama penulis | Wajib diisi dan maksimal 100 karakter | Belum diterapkan karena data disimpan secara lokal | Nama penulis harus diisi / Nama penulis maksimal 100 karakter |
| 3 | Deskripsi buku | Wajib diisi dan maksimal 500 karakter | Belum diterapkan karena data disimpan secara lokal | Deskripsi buku harus diisi / Deskripsi maksimal 500 karakter |
| 4 | Jumlah stok | Wajib diisi, berupa bilangan bulat, tidak negatif, dan maksimal 10.000 | Belum diterapkan karena data disimpan secara lokal | Jumlah stok harus diisi / Stok harus berupa bilangan bulat / Stok tidak boleh negatif / Stok maksimal 10.000 |
| 5 | Foto sampul | Dipilih melalui file picker pada browser | Belum diterapkan karena tidak menggunakan backend | Foto dapat dibatalkan tanpa menyimpan perubahan |

## 3. Implementasi Validasi

Validasi diterapkan menggunakan komponen `Form`, `GlobalKey<FormState>`, dan `TextFormField` pada Flutter.

Pemeriksaan dilakukan sebelum data buku disimpan. Apabila terdapat input yang tidak sesuai, aplikasi menampilkan pesan kesalahan dan proses penyimpanan dihentikan.

## 4. Pengujian

Seluruh skenario pengujian validasi input telah dicoba pada aplikasi PustakaKu melalui Google Chrome. Hasil pengujian menunjukkan bahwa aplikasi dapat menolak input yang tidak sesuai dan menerima data yang valid.

## 5. Catatan Validasi Server

Aplikasi PustakaKu pada tugas ini menggunakan penyimpanan lokal melalui IndexedDB dan belum memiliki backend khusus untuk pengelolaan data buku. Oleh karena itu, validasi server belum diterapkan.
