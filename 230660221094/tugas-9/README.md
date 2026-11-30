# TUGAS 9 — IMPLEMENTASI KONSUMSI REST API

## 1. Identitas Mahasiswa

| Keterangan | Informasi |
|---|---|
| Nama | Kikania Zahra |
| NIM | 230660221094 |
| Kelas | SI-VIIB |
| Mata Kuliah | Pemrograman Aplikasi Bergerak |
| Nama Proyek | SIPUSKAM – Sistem Informasi Perpustakaan Kampus |

## 2. Deskripsi Tugas

Tugas ini merupakan implementasi konsumsi REST API pada aplikasi SIPUSKAM menggunakan Flutter dan bahasa pemrograman Dart. Implementasi dilakukan dengan menggunakan HTTP GET untuk mengambil data dan HTTP POST untuk mengirimkan data ke server API.

API yang digunakan adalah JSONPlaceholder (`https://jsonplaceholder.typicode.com`). Layanan ini digunakan sebagai API simulasi untuk menguji proses komunikasi antara aplikasi Flutter dan server.

## 3. Fitur yang Diimplementasikan

1. Mengambil daftar data dari server menggunakan HTTP GET.
2. Mengirimkan data menggunakan HTTP POST.
3. Menampilkan indikator loading ketika proses pengambilan data berlangsung.
4. Menampilkan pesan ketika data berhasil dimuat.
5. Menampilkan pesan error dan tombol untuk mencoba kembali.
6. Melakukan validasi input sebelum data dikirim.
7. Menonaktifkan tombol tambah ketika proses pengiriman sedang berlangsung.

## 4. Struktur Berkas

| No. | Nama Berkas | Keterangan |
|---|---|---|
| 1 | `service-api.dart` | Mengelola komunikasi HTTP GET dan POST serta pemrosesan data JSON. |
| 2 | `halaman-api.dart` | Menampilkan halaman integrasi REST API dan interaksi pengguna. |
| 3 | `catatan-integrasi-api.md` | Dokumentasi endpoint, metode HTTP, struktur data, dan penanganan error. |
| 4 | `screenshot-loading.png` | Bukti tampilan ketika aplikasi sedang memuat data. |
| 5 | `screenshot-sukses.png` | Bukti tampilan ketika data berhasil dimuat atau ditambahkan. |
| 6 | `screenshot-error.png` | Bukti tampilan ketika terjadi kesalahan saat mengakses API. |

## 5. Cara Menjalankan Aplikasi

1. Pastikan Flutter dan Dart sudah terpasang.
2. Buka folder proyek SIPUSKAM melalui Visual Studio Code.
3. Jalankan perintah berikut pada terminal:

   ```bash
   flutter pub get
   ```

4. Jalankan aplikasi menggunakan Chrome:

   ```bash
   flutter run -d chrome
   ```

5. Buka halaman Integrasi REST API melalui ikon cloud pada aplikasi.

## 6. Pernyataan Penggunaan AI

Dalam pengerjaan tugas ini, saya menggunakan ChatGPT sebagai alat bantu untuk memahami konsep REST API, memperoleh arahan implementasi kode Flutter, memperbaiki struktur kode, dan membantu menyusun dokumentasi. Seluruh kode dan hasil implementasi tetap diperiksa serta diuji secara mandiri agar sesuai dengan kebutuhan tugas.

## 7. Refleksi

Melalui tugas ini, saya memahami cara mengintegrasikan aplikasi Flutter dengan REST API menggunakan metode HTTP GET dan POST. Saya juga mempelajari cara menangani proses loading, keberhasilan pengambilan data, validasi input, serta kesalahan komunikasi dengan server. Pengalaman ini membantu saya memahami proses komunikasi antara aplikasi mobile dan layanan backend secara lebih praktis.