# Jawaban Quiz Pertemuan 12 — Validasi dan Keamanan Praktis

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 12  
**CPMK:** CPMK-4  
**Project:** FasKampus

### Soal 1 — Validasi Client dan Server

Validasi client adalah pemeriksaan data yang dilakukan langsung pada aplikasi sebelum data dikirim ke server. Contohnya pada aplikasi FasKampus, pengguna harus mengisi tujuan kegiatan minimal 5 karakter dan memilih tanggal pengajuan yang sesuai.

Sedangkan validasi server adalah pemeriksaan data yang dilakukan oleh server setelah menerima permintaan dari aplikasi. Server akan memeriksa kembali apakah data yang dikirim sudah sesuai dengan aturan bisnis.

Validasi pada form Flutter saja tidak cukup karena pemeriksaan di sisi client masih bisa dilewati atau dimanipulasi oleh pengguna. Data juga bisa dikirim langsung ke API tanpa melalui form aplikasi. Oleh karena itu, validasi harus dilakukan pada client dan server agar data yang masuk tetap sesuai aturan.

### Soal 2 — HTTPS dan Token

Jika aplikasi mengirim token melalui endpoint `http://api.example.com`, maka komunikasi tersebut tidak terenkripsi. Hal ini berisiko membuat token disadap oleh pihak lain ketika data dikirim melalui jaringan.

Apabila token berhasil diketahui pihak lain, token tersebut dapat digunakan untuk mengakses API sebagai pengguna yang memiliki token tersebut.

Perbaikan yang harus dilakukan adalah menggunakan HTTPS agar komunikasi antara aplikasi dan server terenkripsi. Selain itu, token tidak boleh ditulis langsung di source code atau ditampilkan pada log. Pengelolaan token juga harus dilakukan dengan aman, misalnya menggunakan secure storage pada perangkat.

### Soal 3 — Secure Storage

Token sebaiknya disimpan menggunakan secure storage karena penyimpanan tersebut memanfaatkan mekanisme keamanan yang disediakan oleh platform, seperti Android Keystore atau iOS Keychain. Dengan begitu, token tidak disimpan secara langsung di dalam source code atau file biasa yang lebih mudah diketahui pihak lain.

Jika token ditulis di source code, token dapat ikut terbaca ketika project dibagikan atau diunggah ke GitHub. Jika token ditampilkan pada log, orang lain yang dapat mengakses log berpotensi melihat informasi tersebut.

Ketika pengguna logout, aplikasi harus menghapus token dari secure storage, mengakhiri sesi pengguna, dan mengarahkan pengguna kembali ke halaman login. Dengan demikian, token dari sesi sebelumnya tidak dapat digunakan kembali melalui aplikasi setelah logout.

### Soal 4 — Permission

Meminta permission kamera saat aplikasi pertama kali dibuka merupakan tindakan yang kurang tepat karena pengguna belum tentu membutuhkan fitur kamera pada saat itu. Hal ini dapat membuat pengguna merasa terganggu dan menolak izin yang diminta.

Alur permission yang lebih tepat adalah meminta izin kamera ketika pengguna membuka fitur yang membutuhkan kamera, misalnya saat ingin mengambil foto lampiran pada formulir pengajuan FasKampus.

Sebelum meminta izin, aplikasi sebaiknya menjelaskan alasan penggunaan kamera kepada pengguna. Jika pengguna memberikan izin, aplikasi dapat menjalankan fitur kamera. Jika pengguna menolak izin, aplikasi harus menampilkan pemberitahuan yang jelas dan tetap menyediakan pilihan lain apabila memungkinkan, seperti memilih file dari penyimpanan perangkat.

### Soal 5 — Security Checklist

Berikut lima pemeriksaan keamanan yang dapat diterapkan pada project mobile FasKampus beserta bukti pengujiannya.

| No. | Pemeriksaan Keamanan | Bukti yang Dapat Digunakan |
|---|---|---|
| 1 | Memastikan semua input wajib divalidasi sebelum dikirim. | Screenshot form yang menampilkan pesan kesalahan ketika input kosong. |
| 2 | Memastikan komunikasi API menggunakan HTTPS. | Konfigurasi endpoint API yang menggunakan `https://`. |
| 3 | Memastikan token tidak ditulis langsung pada source code atau log. | Pemeriksaan source code dan log yang tidak menampilkan token. |
| 4 | Memastikan permission diminta sesuai kebutuhan fitur. | Screenshot dialog permission ketika pengguna membuka fitur kamera. |
| 5 | Memastikan pesan kesalahan tidak menampilkan informasi internal atau data sensitif. | Screenshot pesan kesalahan yang ditampilkan secara umum tanpa detail teknis server. |

### Kesimpulan

Dari materi Pertemuan 12, saya memahami bahwa keamanan aplikasi mobile tidak hanya bergantung pada tampilan dan validasi form. Aplikasi juga harus memperhatikan keamanan komunikasi data, penyimpanan token, penggunaan permission, dan pemeriksaan data pada server. Dengan menerapkan hal tersebut, aplikasi FasKampus dapat menjadi lebih aman dan lebih baik dalam mengelola data pengajuan fasilitas