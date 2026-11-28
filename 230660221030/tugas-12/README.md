# PustakaKu

## 1. Deskripsi Aplikasi

PustakaKu merupakan aplikasi perpustakaan berbasis Flutter yang digunakan untuk mengelola data buku dan peminjaman. Aplikasi ini dikembangkan sebagai proyek mata kuliah Pemrograman Aplikasi Bergerak.

Aplikasi memiliki fitur pengelolaan data buku, penambahan foto sampul buku, penyimpanan data secara lokal, serta validasi input untuk memastikan data yang dimasukkan sesuai dengan ketentuan.

## 2. Fitur Aplikasi

- Menampilkan daftar buku dalam katalog.
- Menambahkan data buku baru.
- Menambahkan dan mengganti foto sampul buku melalui galeri.
- Menampilkan detail buku.
- Menyimpan data buku menggunakan IndexedDB.
- Menyimpan foto buku dalam bentuk bytes.
- Mengelola data peminjaman buku.
- Melakukan validasi input sebelum data buku disimpan.

## 3. Teknologi dan Dependensi

Aplikasi dikembangkan menggunakan:

- Flutter
- Dart
- Visual Studio Code
- Google Chrome

Package yang digunakan untuk fitur aplikasi:

- `image_picker` — memilih foto dari galeri.
- `sembast` — pengelolaan penyimpanan data.
- `sembast_web` — penyimpanan data melalui IndexedDB pada Flutter Web.

## 4. Cara Menjalankan Aplikasi

Pastikan Flutter SDK sudah terpasang dan Google Chrome tersedia.

Jalankan perintah berikut melalui terminal VS Code:

```bash
flutter pub get
```

Kemudian jalankan aplikasi:

```bash
flutter run -d chrome
```

Aplikasi akan terbuka melalui browser Google Chrome.

## 5. Fitur Validasi Input

Validasi input diterapkan pada formulir penambahan buku menggunakan `Form`, `GlobalKey<FormState>`, dan `TextFormField`.

Aturan validasi meliputi:

| Input | Ketentuan |
|---|---|
| Judul buku | Wajib diisi, maksimal 100 karakter |
| Nama penulis | Wajib diisi, maksimal 100 karakter |
| Deskripsi buku | Wajib diisi, maksimal 500 karakter |
| Jumlah stok | Wajib diisi, berupa bilangan bulat, tidak negatif, maksimal 10.000 |

Apabila input tidak sesuai, aplikasi menampilkan pesan kesalahan dan menghentikan proses penyimpanan.

## 6. Pengujian Validasi

Pengujian dilakukan menggunakan Google Chrome dengan beberapa kondisi:

- Formulir dikosongkan.
- Judul melebihi 100 karakter.
- Nama penulis melebihi 100 karakter.
- Deskripsi melebihi 500 karakter.
- Jumlah stok berupa huruf.
- Jumlah stok bernilai negatif.
- Jumlah stok melebihi 10.000.
- Seluruh data diisi dengan benar.

Hasil pengujian menunjukkan bahwa seluruh skenario berhasil dijalankan sesuai dengan aturan validasi yang diterapkan.

## 7. Keamanan Aplikasi

Penerapan keamanan pada aplikasi meliputi:

- Validasi input pada sisi client.
- Penanganan pembatalan pemilihan foto.
- Penggunaan file picker browser untuk memilih foto.
- Pesan kesalahan umum kepada pengguna.
- Detail kesalahan teknis ditampilkan melalui `debugPrint` untuk kebutuhan pengembangan.

### Keterbatasan Keamanan

Aplikasi masih menggunakan penyimpanan lokal melalui IndexedDB untuk pengelolaan data buku. Oleh karena itu:

- Validasi server belum diterapkan pada pengelolaan data buku.
- Autentikasi pengguna belum tersedia.
- Token autentikasi dan secure storage belum digunakan.
- Fitur login dan logout belum tersedia.
- Komunikasi HTTPS dengan backend khusus pengelolaan data buku belum diterapkan.

## 8. Penyimpanan Data

Data buku disimpan menggunakan IndexedDB melalui Sembast Web. Foto sampul buku disimpan dalam bentuk bytes sehingga dapat ditampilkan kembali pada katalog dan halaman detail buku.

Penyimpanan lokal memungkinkan data tetap tersedia ketika halaman aplikasi dimuat ulang melalui browser yang sama. Data belum tersinkronisasi dengan server.

## 9. Platform Pengujian

| Keterangan | Hasil |
|---|---|
| Framework | Flutter |
| Bahasa pemrograman | Dart |
| Platform | Flutter Web |
| Browser | Google Chrome |
| Penyimpanan | IndexedDB |
| Pengujian kode | Flutter Analyze |
| Hasil analisis | Tidak ditemukan error, terdapat informasi lint |

## 10. Deklarasi Penggunaan AI

Dalam proses pengembangan aplikasi PustakaKu, AI digunakan sebagai alat bantu untuk memahami konsep pemrograman Flutter, membantu penyusunan dan pemeriksaan kode, serta menyusun dokumentasi proyek. Implementasi, penyesuaian kode, dan pengujian aplikasi dilakukan oleh pengembang.

## 11. Kesimpulan

Aplikasi PustakaKu telah menerapkan fitur pengelolaan buku, penambahan foto sampul, penyimpanan data lokal, dan validasi input. Pengujian menunjukkan bahwa fitur validasi dapat menolak input yang tidak sesuai dan menerima data yang valid. Pengembangan keamanan lebih lanjut masih diperlukan, khususnya pada autentikasi pengguna, validasi server, dan komunikasi dengan backend.
