# Jawaban Quiz Pertemuan 12 — Validasi dan Keamanan Praktis

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 12  
**Nama Proyek:** PustakaKu

### 1. Validasi Client dan Server

Validasi client merupakan pemeriksaan data yang dilakukan langsung pada sisi aplikasi sebelum data dikirim atau disimpan. Pada Flutter, validasi dapat dilakukan menggunakan `TextFormField` dan `validator` untuk memastikan input sesuai dengan aturan, seperti kolom wajib diisi, batas jumlah karakter, dan format angka.

Sementara itu, validasi server merupakan pemeriksaan data yang dilakukan oleh server ketika menerima permintaan dari aplikasi. Validasi ini bertujuan memastikan data tetap sesuai dengan aturan meskipun ada pengguna yang mencoba melewati pemeriksaan pada aplikasi.

Validasi pada form Flutter saja tidak cukup untuk melindungi aturan bisnis karena pemeriksaan di sisi client dapat dimanipulasi atau dilewati. Oleh karena itu, aplikasi yang menggunakan backend perlu menerapkan validasi kembali di sisi server agar keamanan dan konsistensi data lebih terjamin.

### 2. HTTPS dan Token

Pengiriman token melalui endpoint HTTP memiliki risiko keamanan karena komunikasi tidak dienkripsi. Akibatnya, token dapat disadap oleh pihak lain melalui serangan seperti *Man-in-the-Middle* (MITM). Jika token berhasil diperoleh, pihak tersebut berpotensi mengakses layanan API dengan menggunakan identitas pengguna.

Perbaikannya adalah menggunakan HTTPS agar komunikasi antara aplikasi dan server dienkripsi menggunakan TLS. Selain itu, token perlu disimpan secara aman, tidak ditampilkan pada log, serta memiliki masa berlaku dan mekanisme pembaruan token yang sesuai.

### 3. Secure Storage

Token sebaiknya disimpan menggunakan penyimpanan aman platform, seperti Android Keystore atau iOS Keychain melalui library secure storage. Hal ini karena penyimpanan tersebut memberikan perlindungan terhadap data sensitif dengan memanfaatkan mekanisme keamanan perangkat.

Token tidak boleh ditulis langsung pada source code karena dapat diketahui oleh orang lain ketika kode diperiksa atau aplikasi dibongkar. Token juga tidak boleh dimasukkan ke dalam log karena dapat terekspos melalui catatan aktivitas aplikasi.

Saat pengguna melakukan logout, aplikasi harus menghapus token dan data autentikasi yang tersimpan agar sesi pengguna berakhir. Dengan demikian, token tidak dapat digunakan kembali melalui aplikasi setelah logout.

### 4. Permission

Meminta permission kamera saat pertama kali aplikasi dibuka kurang tepat karena tidak semua pengguna langsung membutuhkan fitur kamera. Hal tersebut dapat mengganggu pengalaman pengguna dan membuat pengguna memberikan izin tanpa memahami tujuan penggunaannya.

Alur yang lebih tepat adalah meminta permission ketika pengguna membuka fitur yang membutuhkan akses kamera, misalnya saat memilih atau mengambil foto buku. Sebelum menampilkan permintaan izin, aplikasi dapat memberikan penjelasan mengenai tujuan penggunaan kamera. Jika pengguna memberikan izin, fitur dapat dijalankan. Jika izin ditolak, aplikasi perlu memberikan informasi dan menyediakan alternatif, seperti memilih foto dari galeri apabila fitur tersebut tersedia.

### 5. Security Checklist

Berikut lima pemeriksaan keamanan untuk project mobile beserta bukti yang dapat digunakan:

| No. | Pemeriksaan Keamanan | Bukti |
|---|---|---|
| 1 | Memastikan input pengguna telah divalidasi, seperti kolom wajib, batas karakter, dan format angka. | Screenshot pengujian validasi form. |
| 2 | Memastikan komunikasi API menggunakan HTTPS. | Konfigurasi endpoint API yang menggunakan HTTPS. |
| 3 | Memastikan token tidak ditulis langsung pada source code atau log. | Pemeriksaan source code dan log aplikasi. |
| 4 | Memastikan permission hanya diminta ketika fitur yang membutuhkannya digunakan. | Screenshot alur permintaan permission. |
| 5 | Memastikan data sensitif tidak disimpan secara sembarangan dan dihapus ketika logout. | Pemeriksaan implementasi secure storage dan fungsi logout. |

Pada proyek PustakaKu, pemeriksaan validasi input telah diterapkan pada form penambahan buku, termasuk validasi judul, penulis, deskripsi, dan stok. Sementara itu, pemeriksaan HTTPS, secure storage